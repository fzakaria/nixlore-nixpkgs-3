From: "jbeigel" <jbeigel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm and clang conflict
Date: Fri, 03 Nov 2017 14:34:00 +0000
Message-ID: <3530.c341720565@nixpkgs.nixlore.dev>
In-Reply-To: <3530@nixpkgs.nixlore.dev>
References: <3530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3530#issuecomment-341720565
X-GitHub-Login: jbeigel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem (still or again):

```
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
$ nix-env -i llvm clang
installing ‘llvm-5.0.0’
installing ‘clang-4.0.1’
building path(s) ‘/nix/store/x16jdwb45rbmmwk9bc4j1am38xb1rily-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/ih7789h668y8xng78gav67rg8qklwg7s-clang-4.0.1/lib/LLVMgold.so’ and ‘/nix/store/05pgn9brj0v8rg54dqbw9vwvk1jab9bg-llvm-5.0.0/lib/LLVMgold.so’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/qhd1dn569dy7dqf7xgcrqgs7jvrk8s30-user-environment.drv’ failed with exit code 2
error: build of ‘/nix/store/qhd1dn569dy7dqf7xgcrqgs7jvrk8s30-user-environment.drv’ failed
```
