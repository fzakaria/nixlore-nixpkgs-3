From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 10 Sep 2018 05:13:39 +0000
Message-ID: <38624.c419789286@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-419789286
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested. Seems to partially work:
```
$ nix-env -f "<nixpkgs>" -iA gdb
$ sudo codesign -s "$signing-identity" --detached-database $(readlink $(which gdb))
$ codesign --verify $(readlink $(which gdb)) && echo success
success
```
However, GDB still does not work... Still suggests that it's not codesigned. So for some reason, `codesign --verify` is not quite the same thing. Anyone have any thoughts?

EDIT: Oh, also, just to show that the binary was unaltered:
```
$ nix verify $(readlink $(which gdb))
[1 paths verified]
```
