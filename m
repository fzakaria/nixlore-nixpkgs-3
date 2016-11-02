From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Wed, 02 Nov 2016 21:44:55 +0000
Message-ID: <20108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cleanup enabled by https://github.com/NixOS/nixpkgs/pull/19940. This too leads up to https://github.com/NixOS/nixpkgs/pull/15043. I pulled some more commits from #15043 so that now `top-level/stdenv.nix` hardly needs to exist.

Cross compiling still behaviors weird (I don't want to change semantics with this patch), but the weirdness is syntactically isolated from normal behavior: `pkgs/stdenv/cross/default.nix` won't be imported unless one is cross compiling and the weirdness is confined to there.

~~@zimbatm this should basically be what you reviewed originally, modulo identifier renaming.~~

###### Things done

I modified @DavidEGrayson's excellent test script at https://gist.github.com/Ericson2314/fc745290db68b20235bdc457961b3658 . It now just checks for all combinations with *all* combinations: native target, cross compiling, custom stdenvs, and custom stdenvs + cross compiling. You can replicate my results by running
```shell
nix-instantiate --eval -E 'import (builtins.fetchTarball https://gist.github.com/Ericson2314/fc745290db68b20235bdc457961b3658/archive/master.tar.gz) {}' -A testsPass
```

CC @nbp @DavidEGrayson

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20108
base-commit: 0e78ed82bfe660ac3ef7ff343527dc47d9536468
