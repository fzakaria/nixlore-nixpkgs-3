From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Thu, 28 Apr 2016 10:58:30 +0000
Message-ID: <1248.c215388729@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-215388729
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, very good point @peti ! I don't know how I missed talking about that.
The answer is no, however. The lookup still happens, if I comment out [the two `::1` lines](https://gist.github.com/NotaseCretagen/4f0b76cce6c098877029035818eddcd9#file-hosts-L15-L16) (but kept the `::1 localhost` line which comes with a msvp hosts file which I downloaded because I currently couldn't edit it out due to file being symlinked)

Tested on [this file](https://gist.github.com/NotaseCretagen/4f0b76cce6c098877029035818eddcd9#file-hosts-L11)
with both `127.0.0.1 vbox1 vbox1` and `127.0.0.1 vbox1` variants separately.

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
tcpdump: listening on enp0s3, link-type EN10MB (Ethernet), capture size 262144 bytes
12:50:54.945108 IP (tos 0x0, ttl 64, id 25560, offset 0, flags [DF], proto UDP (17), length 51)
    vbox1.33660 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c4f -> 0xd443!] 36228+ AAAA? vbox1. (23)
12:50:54.956309 IP (tos 0x0, ttl 64, id 25561, offset 0, flags [DF], proto UDP (17), length 66)
    vbox1.44428 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c5e -> 0x1768!] 1309+ PTR? 8.8.8.8.in-addr.arpa. (38)
12:50:55.038533 IP (tos 0x0, ttl 64, id 25629, offset 0, flags [DF], proto UDP (17), length 68)
    vbox1.58517 > google-public-dns-a.google.com.domain: [bad udp cksum 0x1c60 -> 0x56e8!] 51465+ PTR? 15.2.0.10.in-addr.arpa. (40)
```

To fix(no outgoing query) just uncomment the second line(although I uncomment both) here: https://gist.github.com/NotaseCretagen/4f0b76cce6c098877029035818eddcd9#file-hosts-L15-L16
