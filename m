From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Wed, 01 May 2019 20:09:34 +0000
Message-ID: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On today's master (5036d028551754f8935458c8347bdbe158a76899) - and probably others - building the `cargoDeps` attribute of many `buildRustPackage` package produces an output that differs from the output on another architecture. Nix will display a hash mismatch. I tried with x86_64-linux and aarch64-linux.


### Steps to reproduce

Execute this on aarch64 and x86_64. The aarch64 build produces the below output while x86_64 is happy with the hash in nixpkgs.

```shell
$ nix build -f https://github.com/NixOS/nixpkgs/archive/5036d028551754f8935458c8347bdbe158a76899.tar.gz rainicorn.cargoDeps
hash mismatch in fixed-output derivation '/nix/store/101dawfkl5y7da9pw4h8qvs1b0xpq7vv-rainicorn-1.0.0-vendor':
  wanted: sha256:14kd25mw6m20blqcr221cclcqxw0j229zxq8hsaay6q7jgv0c7a0
  got:    sha256:07zsj12g4ff0cdb9pwz302vxvajr8g6nl3bpz4vdyi84csfvmahz
[0 built (1 failed), 16.0 MiB DL]
error: build of '/nix/store/8dzf656w49s9nwg2q1va8i6z5qfc2jms-rainicorn-1.0.0-vendor.drv' failed

```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.


 - system: `"aarch64-linux"`
 - host os: `Linux 5.0.2, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6631_e58a7144`
 - nixpkgs: `/run/current-system/nixpkgs`

and

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6631_e58a7144`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1, nixos-17.09-17.09.3269.14f9ee66e63, nixos-18.03-18.03.133402.cb0e20d6db9, nixos-18.09-18.09.2532.571b40d3f50, nixos-19.03-19.03.172361.cf3e277dd0b, nixos-unstable-19.09pre177249.dfd8f84aef1"`
 - channels(andi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60668
