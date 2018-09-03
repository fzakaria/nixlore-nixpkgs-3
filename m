From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Dont use obsolete platform aliases
Date: Mon, 03 Sep 2018 15:42:40 +0000
Message-ID: <45820.c418148588@nixpkgs.nixlore.dev>
In-Reply-To: <45820@nixpkgs.nixlore.dev>
References: <45820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45820#issuecomment-418148588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this breaks stuff.  Have you noticed the windows builds on Hydra?  Before:
```
$ nix eval -f pkgs/top-level/release-cross.nix crossMingw32.boehmgc.x86_64-linux.system
"x86_64-linux"
```
After:
```
$ nix eval -f pkgs/top-level/release-cross.nix crossMingw32.boehmgc.x86_64-linux.system
"i686-windows"
```
