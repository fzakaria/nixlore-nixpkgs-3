From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Wed, 27 Apr 2016 16:52:31 +0000
Message-ID: <1248.c215146139@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-215146139
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: if you want to avoid an outgoing AAAA DNS query for yourhostnamehere when `hostname -f` happens, then add a line in /etc/hosts like `::1 yourhostnamehere`.

Hi. I didn't read this whole thread but, if an ipv6 entry for the host is missing(even though ipv6 is disabled in 2 ways - see below), then an outgoing DNS query is issued regardless.
eg.
\1. (term1) sudo tcpdump -vvvvv dst port 53
\2. (term2) sudo systemctl restart nscd && hostname -va

(term2)
```
$ sudo systemctl restart nscd && hostname -va
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_aliases=`localhost'
Result: h_addr_list=`::1'
localhost 
```
(term1)
```
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
18:33:22.602116 IP (tos 0x0, ttl 64, id 16578, offset 0, flags [DF], proto UDP (17), length 51)
    vbox1.44705 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0xc2db!] 29639+ AAAA? vbox1. (23)
18:33:22.605198 IP (tos 0x0, ttl 64, id 16579, offset 0, flags [DF], proto UDP (17), length 66)
    vbox1.50319 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c5e -> 0xc6c9!] 16056+ PTR? 8.8.8.8.in-addr.arpa. (38)
18:33:22.666087 IP (tos 0x0, ttl 64, id 16593, offset 0, flags [DF], proto UDP (17), length 68)
    vbox1.57417 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c60 -> 0xa1f5!] 33352+ PTR? 15.2.0.10.in-addr.arpa. (40)
^C
```
with `/etc/hosts`:
```
127.0.0.1 localhost
```
and with `/proc/cmdline` containing `ipv6.disable=1` and `configuration.nix` having `networking.enableIPv6 = false;`. (as confirmed by https://github.com/NixOS/nixpkgs/blob/ae74c356d94b795eb07dfe9978788b49b70f5959/nixos/modules/config/networking.nix#L154-L161 )

\3. (term2) Can also replace `hostname -va` with `hostname -f` or `hostname -vf` to get the same outgoing dns query:
```
$ sudo systemctl restart nscd && hostname -vf
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_aliases=`localhost'
Result: h_addr_list=`::1'
vbox1
```
It gets the right hostname `vbox1` but at the price of an outgoing dns query:
```
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
18:39:00.837940 IP (tos 0x0, ttl 64, id 61535, offset 0, flags [DF], proto UDP (17), length 51)
    vbox1.59371 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0x20f2!] 56422+ AAAA? vbox1. (23)
18:39:00.841228 IP (tos 0x0, ttl 64, id 61536, offset 0, flags [DF], proto UDP (17), length 66)
    vbox1.52334 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c5e -> 0x8887!] 29979+ PTR? 8.8.8.8.in-addr.arpa. (38)
18:39:00.881220 IP (tos 0x0, ttl 64, id 61564, offset 0, flags [DF], proto UDP (17), length 68)
    vbox1.52236 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c60 -> 0x490d!] 61293+ PTR? 15.2.0.10.in-addr.arpa. (40)
^C
```
Unplugging cable (even though we're in virtualbox), will still make this work, just rerun step 1 and 3 above.

<s>
```
$ sudo systemctl restart nscd && hostname -vf
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_aliases=`localhost'
Result: h_addr_list=`::1'
vbox1
```
</s>

**EDIT2:** grrr I had to edit some wrong pastes! (I kept forgetting to right click and copy, else it would paste the previously copied text!)

<s>
```
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
18:39:00.837940 IP (tos 0x0, ttl 64, id 61535, offset 0, flags [DF], proto UDP (17), length 51)
    vbox1.59371 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0x20f2!] 56422+ AAAA? vbox1. (23)
18:39:00.841228 IP (tos 0x0, ttl 64, id 61536, offset 0, flags [DF], proto UDP (17), length 66)
    vbox1.52334 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c5e -> 0x8887!] 29979+ PTR? 8.8.8.8.in-addr.arpa. (38)
18:39:00.881220 IP (tos 0x0, ttl 64, id 61564, offset 0, flags [DF], proto UDP (17), length 68)
    vbox1.52236 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c60 -> 0x490d!] 61293+ PTR? 15.2.0.10.in-addr.arpa. (40)
^C
```
</s>
```
$ sudo systemctl restart nscd && hostname -vf
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_aliases=`localhost'
Result: h_addr_list=`::1'
vbox1
```
```
$ sudo tcpdump -vvvvv dst port 53
tcpdump: listening on any, link-type LINUX_SLL (Linux cooked), capture size 262144 bytes
19:00:20.099387 IP (tos 0x0, ttl 64, id 31538, offset 0, flags [DF], proto UDP (17), length 51)
    localhost.51123 > localhost.domain: [bad udp cksum 0xfe32 -> 0x7e0f!] 48541+ AAAA? vbox1. (23)
19:00:20.100000 IP (tos 0x0, ttl 64, id 31540, offset 0, flags [DF], proto UDP (17), length 51)
    localhost.39472 > localhost.domain: [bad udp cksum 0xfe32 -> 0xab92!] 48541+ AAAA? vbox1. (23)
^C
```
The permanent fix to avoid the outgoing AAAA dns query for your hostname, is to add this line in `/etc/hosts`:
```
::1 vbox1
```
so now I have:
```
127.0.0.1 localhost

::1 localhost
::1 vbox1
```
Now remember, I still have ipv6 disabled in those 2 places though! But no outgoing AAAA query this time! (note, had to rerun step 1 and 3)
```
$ sudo systemctl restart nscd && hostname -vf
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_addr_list=`::1'
vbox1
```
```
$ sudo tcpdump -vvvvv dst port 53
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
^C
```
Btw, now `hostname -va` resolved to nothing:
```
$ sudo systemctl restart nscd && hostname -va
gethostname()=`vbox1'
Resolving `vbox1' ...
Result: h_name=`vbox1'
Result: h_addr_list=`::1'

```
Hmm, I guess I should add an alias maybe... `::1 vbox1 vbox1` let's say.
or just replace `::1 localhost` with `::1 vbox1 localhost` ...

So, why was this bad? at some point in Gentoo or/and Manjaro, running `startx` and `mc` for the first time, while network cable was unplugged, would hang and I found out it's because they both were running `hostname -f`, however in nixos they don't seem to do that! (but I only tested `mc` aka midnight commander)

**EDIT:** tested on nixos-unstable channel
`<<< Welcome to NixOS 16.09.git.32b7b00M (\m) - \l >>>`
