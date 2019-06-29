From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Language packs are not automatically installed for KDE apps
Date: Sat, 29 Jun 2019 22:51:52 +0000
Message-ID: <63934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63934
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Language packs for KDE apps are not installed even when the relevant options are installed
See also https://github.com/NixOS/nixpkgs/issues/3541

### Steps to reproduce

- Add `i18n.defaultLocale="it_IT.UTF_8";environment.systemPackages=[pkgs.ksysguard]`to `/etc/nixos/configutation.nix`
- `nixos-rebuild switch`
- See as some menu in KSysGuard entries are in Italian and other are in English.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.09pre183832.20b993ef2c9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183832.20b993ef2c9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63934
