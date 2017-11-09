From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Qt 5: revert 5.9.2; remove build temporary directory
Date: Thu, 09 Nov 2017 13:42:23 +0000
Message-ID: <31357.c343157632@nixpkgs.nixlore.dev>
In-Reply-To: <31357@nixpkgs.nixlore.dev>
References: <31357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31357#issuecomment-343157632
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I've noticed that somehow `cmd = $$system("type -p $$2")` in `defineTest(qtHaveModule)` in `qtbase.patch` is impure, it executes `type` in `/bin/sh` on NixOS and Linux, and this fails on Linux when `/bin/sh` is `dash` because its `type` prints
```
$ type -p ls
-p: not found
ls is /bin/ls
```
and then `qmake` attemps to execute `-p: not found uic is /nix/store/...`. `command -v` prints just the path in both `bash` and `dash`, but maybe we could find a pure solution?
