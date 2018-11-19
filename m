From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Mon, 19 Nov 2018 20:15:32 +0000
Message-ID: <50212.c440027346@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-440027346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=98b188f4-ac2a-4d2f-9c89-67cd195593cc)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgs.tests.cross.hello

Partial log (click to expand)
```
Cannot nix-instantiate `pkgs.tests.cross.hello' because:
error: while evaluating the attribute 'buildCommand' of the derivation 'test-hello-2.10-aarch64-unknown-linux-android' at /private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating anonymous function at /private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/build-support/exe-wrapper/default.nix:3:1, called from /private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/test/cross/default.nix:56:16:
Don't know how to run aarch64-unknown-linux-android executables.

```
