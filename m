From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locale support in nix-shell --pure
Date: Tue, 19 Dec 2017 15:05:26 +0000
Message-ID: <32848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32848
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In nix-shell --pure using:

`LC_NUMERIC=en_US printf "%s %'.f\n" "10" "20"` gives a warning 
` warning: setlocale: LC_NUMERIC: cannot change locale (en_US): No such file or directory`

Is there any mechanism to use locales on NixOS, other systems with Nix installed (Macs/Debian/Ubuntu/Windows?) in nix-shell?

locale is part of `glibc`. Is glibc working on a modern Mac?

If `locale-gen` is present, then it should be possible to properly configure the locales from within the nix-shell environment.

Related issue: https://github.com/NixOS/nixpkgs/issues/21820

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32848
