From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 23 May 2017 23:31:10 +0000
Message-ID: <1248.c303566546@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-303566546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

myhostname was broken at some point (nss module was not in library path of nscd), but it works again and returns an ip for the hostname:

```
╭─[/etc/nixos/nixpkgs]─[joerg@turingmachine]
╰─[:)] % hostname -f
turingmachine
$ getent ahostsv4 turingmachine     
169.254.164.33  STREAM turingmachine
169.254.164.33  DGRAM
169.254.164.33  RAW
172.22.213.17   STREAM
172.22.213.17   DGRAM
172.22.213.17   RAW
172.23.75.82    STREAM
172.23.75.82    DGRAM
172.23.75.82    RAW
10.0.0.1        STREAM
10.0.0.1        DGRAM
10.0.0.1        RAW
172.17.0.1      STREAM
172.17.0.1      DGRAM
172.17.0.1      RAW
$ getent ahostsv6 turingmachine                                                                                                             
fd42:4992:6a6d:600::1 STREAM turingmachine
fd42:4992:6a6d:600::1 DGRAM
fd42:4992:6a6d:600::1 RAW
fe80::6af7:28ff:feb2:8706 STREAM
fe80::6af7:28ff:feb2:8706 DGRAM
fe80::6af7:28ff:feb2:8706 RAW
fe80::3602:86ff:fe1a:7b47 STREAM
fe80::3602:86ff:fe1a:7b47 DGRAM
fe80::3602:86ff:fe1a:7b47 RAW
fe80::82        STREAM
fe80::82        DGRAM
fe80::82        RAW
fe80::82        STREAM
fe80::82        DGRAM
fe80::82        RAW
fe80::82        STREAM
fe80::82        DGRAM
fe80::82        RAW
fe80::82        STREAM
fe80::82        DGRAM
fe80::82        RAW
fe80::d40f:78ff:fe61:a006 STREAM
fe80::d40f:78ff:fe61:a006 DGRAM
fe80::d40f:78ff:fe61:a006 RAW
```
