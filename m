From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Sun, 19 Mar 2017 19:55:35 +0000
Message-ID: <23621.c287642707@nixpkgs.nixlore.dev>
In-Reply-To: <23621@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#issuecomment-287642707
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you download the tarballs, there is no python included just the processed files. 

And 200 LOC in python to redo what can be done in 2x15 lines of `awk` is just making things unnecessarily complicated. + relying on a TravisCI job + python tends to break over time (version change, libs change, ...) + relying on a personal repo that can disappear or move.

> I used python because xml cannot be parsed reliable with awk 

Yes it can. This is an empty claim. The source can be XML or plain text it would just change the script.
[Arch also disagree](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/iana-etc) with you.
Last but not least : the old package we were using is actually just another `awk` parsing but done on the IANA files in plain text.

> and it also seems that it skipped some lines:

A quick check reveals you have duplicated entries in your processed `services` file :
```shell
[...]
subntbcst-tftp   247/tcp    # SUBNTBCST_TFTP
subntbcst_tftp   247/tcp    # SUBNTBCST_TFTP
subntbcst-tftp   247/udp    # SUBNTBCST_TFTP
subntbcst_tftp   247/udp    # SUBNTBCST_TFTP
[...]
redstorm-join    2346/tcp   # Game Connection Port
redstorm_join    2346/tcp   # Game Connection Port
redstorm-join    2346/udp   # Game Connection Port
redstorm_join    2346/udp   # Game Connection Port
redstorm-find    2347/tcp   # Game Announcement and Location
redstorm_find    2347/tcp   # Game Announcement and Location
redstorm-find    2347/udp   # Game Announcement and Location
redstorm_find    2347/udp   # Game Announcement and Location
redstorm-info    2348/tcp   # Information to query for game status
redstorm_info    2348/tcp   # Information to query for game status
redstorm-info    2348/udp   # Information to query for game status
redstorm_info    2348/udp   # Information to query for game status
redstorm-diag    2349/tcp   # Diagnostics Port
redstorm_diag    2349/tcp   # Diagnostics Port
redstorm-diag    2349/udp   # Diagnostics Port
redstorm_diag    2349/udp   # Diagnostics Port
[...]
mapper-nodemgr   3984/tcp   # MAPPER network node manager
mapper-nodemgr   3984/udp   # MAPPER network node manager
mapper-mapethd   3985/tcp   # MAPPER TCP/IP server
mapper-mapethd   3985/udp   # MAPPER TCP/IP server
mapper-ws-ethd   3986/tcp   # MAPPER workstation server
mapper-ws_ethd   3986/tcp   # MAPPER workstation server
mapper-ws-ethd   3986/udp   # MAPPER workstation server
mapper-ws_ethd   3986/udp   # MAPPER workstation server
```

Also proving the point that XML parsing done in Python is not more reliable just because it's Python.
We could also do a proper XSLT transformation to build the text files but it would be utterly pointless.
