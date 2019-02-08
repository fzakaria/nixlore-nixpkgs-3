From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Fri, 08 Feb 2019 09:51:16 +0000
Message-ID: <54485.c461748252@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-461748252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cw789 yes, but we also need it on macOS. I looked into that.
I hope that all we need to do is to add `C` to `UTF8LINKS`:
https://opensource.apple.com/source/adv_cmds/adv_cmds-118/usr-share-locale.tproj/mklocale/BSDmakefile.auto.html

The package is built in `pkgs/os-specific/darwin/apple-source-releases/adv_cmds` in nixpkgs.

Then we can set `export LANG=C.UTF-8` for all targets.
