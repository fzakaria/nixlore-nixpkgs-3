From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot enable GeoIP2 within Matomo
Date: Mon, 15 Jul 2019 03:53:51 +0000
Message-ID: <64759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64759
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Matomo wants to manage GeoIP2 database files itself, but since it lives in the Nix store, it can't.

### Steps to reproduce

`services.matomo.enable = true;`, complete setup, and go to activate GeoIP2 in the web-based admin interface under Administration -> System - Geolocation. The option will be grayed out.

https://user-images.githubusercontent.com/31168267/61194873-5fcc7800-a679-11e9-8c32-4d5f60f00022.png

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.48, NixOS, 19.03.172844.caacbe98ce1 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172844.caacbe98ce1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64759
