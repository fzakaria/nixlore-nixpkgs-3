From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Fri, 09 Nov 2018 05:27:25 +0000
Message-ID: <48881.c437254388@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-437254388
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might be a bit out of scope but I tried installing nextcloud on several machines and while it seems to work locally (as in wget http://localhost), it doesn't answer to remote connections. I ran wireshark and the server returns no answer. journalctl -b0 shows my connection attempts are blocked:
```
Nov 09 14:08:27 gitolite kernel: refused connection: IN=ens3 OUT= MAC=00:16:3e:df:e6:ca:d0:72:dc:39:7b:7f:08:00 SRC=IP_SRC DST=IP_DEST LEN=72 TOS=0x00 PREC=0x00 TTL=57 ID=27873 DF PROTO=TCP SPT=40968 DPT=80 WINDOW=29200 RES=0x00 SYN URGP=0 
Nov 09 14:08:28 gitolite kernel: refused connection: IN=ens3 OUT= MAC=00:16:3e:df:e6:ca:d0:72:dc:39:7b:7f:08:00 SRC=IP_SRC DST=IP_DEST LEN=72 TOS=0x00 PREC=0x00 TTL=57 ID=6728 DF PROTO=TCP SPT=40970 DPT=80 WINDOW=29200 RES=0x00 SYN URGP=0 
Nov 09 14:08:28 gitolite kernel: refused connection: IN=ens3 OUT= MAC=00:16:3e:df:e6:ca:d0:72:dc:39:7b:7f:08:00 SRC=IP_SRC DST=IP_DEST LEN=72 TOS=0x00 PREC=0x00 TTL=57 ID=27874 DF PROTO=TCP SPT=40968 DPT=80 WINDOW=29200 RES=0x00 SYN URGP=0
```
I looked for an nginx.firewall = enable option but that doesn't seem the case. There is a firewallfilter but I would rather enable it via a boolean than using scary iptables parameters.
