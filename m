From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Fri, 30 Nov 2018 01:06:52 +0000
Message-ID: <50212.c443052964@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-443052964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=159d99f1-35ea-43b0-9c94-730d87363474)

The following builds were skipped because they don't evaluate on x86_64-linux: pkgs.tests.cross.hello.aarch64-multiplatform

Partial log (click to expand)
```
Cannot nix-instantiate `pkgs.tests.cross.hello.aarch64-multiplatform' because:
error: while evaluating the attribute 'buildCommand' of the derivation 'test-hello-2.10-aarch64-unknown-linux-gnu' at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating 'emulator' at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/lib/systems/default.nix:80:18, called from /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/test/cross/default.nix:56:16:
while evaluating the attribute 'platform.isi686' at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/lib/systems/examples.nix:44:5:
attribute 'isi686' missing, at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/lib/systems/default.nix:99:14

```
