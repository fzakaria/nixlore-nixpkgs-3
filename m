From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Thu, 28 Apr 2016 11:27:12 +0000
Message-ID: <1248.c215393824@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-215393824
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that, if `nscd` isn't running, then having only these in `/etc/hosts`:

```
127.0.0.1 localhost.localdomain localhost

127.0.0.1 localhost

```

Will cause both an `A?` and an `AAAA?` outgoing queries.

But I figured, the `A?` wasn't happening due to `nscd` taking care of that part! (while it is running)

```
$ sudo systemctl stop nscd ; hostname -vf
gethostname()=`vbox1'
Resolving `vbox1' ...
hostname: Unknown host

```

```
$ sudo tcpdump -vvvvv dst port 53
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
14:22:55.460294 IP (tos 0x0, ttl 64, id 4641, offset 0, flags [DF], proto UDP (17), length 51)
    10.0.2.15.36167 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0x31d1!] 9772+ AAAA? vbox1. (23)
14:22:55.474560 IP (tos 0x0, ttl 64, id 4645, offset 0, flags [DF], proto UDP (17), length 66)
    10.0.2.15.49736 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c5e -> 0x5adb!] 44269+ PTR? 8.8.8.8.in-addr.arpa. (38)
14:22:55.582051 IP (tos 0x0, ttl 64, id 4707, offset 0, flags [DF], proto UDP (17), length 51)
    10.0.2.15.45998 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0x1bb9!] 12509+ A? vbox1. (23)
14:22:55.585952 IP (tos 0x0, ttl 64, id 4711, offset 0, flags [DF], proto UDP (17), length 68)
    10.0.2.15.38821 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c60 -> 0x0c18!] 24778+ PTR? 15.2.0.10.in-addr.arpa. (40)
^C
```

Now, start that baby up and what do you know?!

```
$ sudo systemctl start nscd ; hostname -vf
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_aliases=`localhost'
Result: h_addr_list=`::1'
vbox1
```

```
$ sudo tcpdump -vvvvv dst port 53
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
14:25:31.133349 IP (tos 0x0, ttl 64, id 7233, offset 0, flags [DF], proto UDP (17), length 51)
    vbox1.46876 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0x70b5!] 48498+ AAAA? vbox1. (23)
14:25:31.145152 IP (tos 0x0, ttl 64, id 7267, offset 0, flags [DF], proto UDP (17), length 66)
    vbox1.52337 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c5e -> 0xd184!] 11291+ PTR? 8.8.8.8.in-addr.arpa. (38)
14:25:31.222660 IP (tos 0x0, ttl 64, id 7323, offset 0, flags [DF], proto UDP (17), length 68)
    vbox1.34852 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c60 -> 0x9e73!] 56815+ PTR? 15.2.0.10.in-addr.arpa. (40)
^C
```

Now, I guess since the `A?` is taken care of by `nscd`, then maybe it should(?) also take care of the `AAAA?` ? or we should not forget to add `::1 vbox1` to /etc/hosts in this case.

Cheers!

**EDIT:** Note that the `PTR` queries are made by tcpdump, to avoid those just add the `-n` arg. ie.

```
sudo tcpdump -vvvvv -n dst port 53
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
15:29:57.036394 IP (tos 0x0, ttl 64, id 5799, offset 0, flags [DF], proto UDP (17), length 51)
    10.0.2.15.38425 > 8.8.8.8.53: [bad udp cksum 0x1c4f -> 0x4358!] 3027+ AAAA? vbox1. (23)
15:29:57.139646 IP (tos 0x0, ttl 64, id 5851, offset 0, flags [DF], proto UDP (17), length 51)
    10.0.2.15.48607 > 8.8.8.8.53: [bad udp cksum 0x1c4f -> 0x61bb!] 57513+ A? vbox1. (23)
```

**EDIT2:** [this](https://github.com/NotaseCretagen/nixosian/blob/ca31d1cda03a8038161491b84f19d794708414b3/configuration.nix#L721-L735) is what I'm using as a workaround, although, I'm not sure if something similar should be [in here](https://github.com/NixOS/nixpkgs/blob/ae74c356d94b795eb07dfe9978788b49b70f5959/nixos/modules/config/networking.nix#L154-L161) instead.
