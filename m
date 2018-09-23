From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild does not install the lastes version of a package
Date: Sun, 23 Sep 2018 12:17:26 +0000
Message-ID: <47215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47215
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I updated the system with `nixos-rebuild switch --update` plasmashell crashed on startup until I reinstalled it with `sudo nix-env -i plasma-workspace`,and the same with powerdevil.
Said commands updated the above programs from 5.13.0 to 5.13.5

### Steps to reproduce

1. Update to the lastest version with `sudo nixos-rebuild switch --upgrade`
2. Restart `plasmashell` and see it crash because of the usual qt versioning hell
3. Run `sudo nix-env -i plasma-workspace` and see it update from 5.13.0 to 5.13.5
4. Restart `plasmashell` without any problems

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 19.03pre153158.7df10f388da (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixpkgs-19.03pre153158.7df10f388da"`
 - channels(pasquale): `"nixpkgs-19.03pre153158.7df10f388da"`
 - nixpkgs: `/home/pasquale/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47215
