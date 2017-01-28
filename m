From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Sat, 28 Jan 2017 22:51:38 +0000
Message-ID: <21148.c275880490@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275880490
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we can set exceptions for certain binaries in `/etc/paxd.conf` as long as we're running [`paxd`](https://github.com/thestinger/paxd/) (which we don't currently package for NixOS). [Here's the relevant section](https://wiki.archlinux.org/index.php/PaX#PaX_exceptions) of the Arch Wiki.  

We can also disable the flags as follows:
```
setfattr -n user.pax.flags -v "emr" /usr/bin/problematic_binary
```
without root, which is one of the options given by the linux-pax-flags project @ttuegel linked to.
