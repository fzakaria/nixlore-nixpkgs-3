From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, treewide: Add missing MIPS arches, and fix existing usage
Date: Wed, 21 Feb 2018 02:38:50 +0000
Message-ID: <35247.c367194873@nixpkgs.nixlore.dev>
In-Reply-To: <35247@nixpkgs.nixlore.dev>
References: <35247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35247#issuecomment-367194873
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offhand this looks reasonable.  It's a bit of groundwork for mips32, but AFAIK not enough to even try to evaluate a mips build just yet.

I ask because other doubles have entries there, and because when I try to use these configs I get something like:

```console
$ nix build -f . --arg crossSystem '{config="mips-unknown-linux-gnu";}' bash
error: while evaluating the attribute 'stdenv' of the derivation 'bash-4.4-p12-mips-unknown-linux-gnu' at /home/will/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'defaultNativeBuildInputs' of the derivation 'stdenv' at /home/will/nixpkgs/pkgs/stdenv/generic/default.nix:72:14:
while evaluating the attribute 'gcc' at /home/will/nixpkgs/pkgs/top-level/all-packages.nix:5798:3:
while evaluating 'lowPrio' at /home/will/nixpkgs/lib/meta.nix:52:13, called from /home/will/nixpkgs/pkgs/top-level/all-packages.nix:5958:10:
while evaluating 'addMetaAttrs' at /home/will/nixpkgs/lib/meta.nix:15:28, called from /home/will/nixpkgs/lib/meta.nix:52:18:
while evaluating 'wrapCC' at /home/will/nixpkgs/pkgs/top-level/all-packages.nix:6713:12, called from /home/will/nixpkgs/pkgs/top-level/all-packages.nix:5958:19:
while evaluating 'wrapCCWith' at /home/will/nixpkgs/pkgs/top-level/all-packages.nix:6697:16, called from /home/will/nixpkgs/pkgs/top-level/all-packages.nix:6713:16:
while evaluating 'callPackageWith' at /home/will/nixpkgs/lib/customisation.nix:113:35, called from /home/will/nixpkgs/pkgs/top-level/all-packages.nix:6698:7:
while evaluating 'makeOverridable' at /home/will/nixpkgs/lib/customisation.nix:72:24, called from /home/will/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /home/will/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /home/will/nixpkgs/lib/customisation.nix:74:12:
while evaluating the attribute 'configureFlags' of the derivation 'glibc-2.26-131-mips-unknown-linux-gnu' at /home/will/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'ARCH' of the derivation 'linux-headers-4.4.10-mips-unknown-linux-gnu' at /home/will/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'platform.kernelArch' at /home/will/nixpkgs/lib/systems/default.nix:25:7:
attribute 'kernelArch' missing, at /home/will/nixpkgs/pkgs/os-specific/linux/kernel-headers/default.nix:17:12
```

Are more similar changes coming? O:)
