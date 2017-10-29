From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8723bs: 2016-04-11 -> 2017-04-06
Date: Sun, 29 Oct 2017 22:29:18 +0000
Message-ID: <28654.c340308384@nixpkgs.nixlore.dev>
In-Reply-To: <28654@nixpkgs.nixlore.dev>
References: <28654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28654#issuecomment-340308384
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I am also seeing this.
```
# nixos-rebuild dry-build --show-trace
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-braid-18.03.git.aa12edd’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘optionalString’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/strings.nix:138:26, called from /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/activation/top-level.nix:39:9:
while evaluating the attribute ‘pkgs’ of the derivation ‘firmware’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the derivation attribute ‘name’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘rtl8723bs.version’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/top-level/all-packages.nix:12583:5:
while evaluating ‘callPackageWith’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/customisation.nix:113:35, called from /etc/nixos/pkgs_me_2/nixpkgs/pkgs/top-level/all-packages.nix:12583:17:
while evaluating ‘makeOverridable’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/customisation.nix:72:24, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/os-specific/linux/rtl8723bs/default.nix:1:1, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/customisation.nix:74:12:
while evaluating ‘mkDerivation’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:15:5, called from /etc/nixos/pkgs_me_2/nixpkgs/pkgs/os-specific/linux/rtl8723bs/default.nix:3:1:
while evaluating ‘addPassthru’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/customisation.nix:135:22, called from /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:166:7:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/check-meta.nix:5:1, called from /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:167:22:
while evaluating ‘throwEvalHelp’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/check-meta.nix:128:19, called from /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/check-meta.nix:194:17:
Package ‘rtl8723bs-4.13.10-2017-04-06’ in /etc/nixos/pkgs_me_2/nixpkgs/pkgs/os-specific/linux/rtl8723bs/default.nix:34 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```

Perhaps I am being dense, but I can't tell what is attempting to pull this package in. I am not doing it explicitly, for sure, and I have one of the new kernels:
```
# uname -a
Linux braid 4.12.8 #1-NixOS SMP Wed Aug 16 20:47:18 UTC 2017 x86_64 GNU/Linux
```
