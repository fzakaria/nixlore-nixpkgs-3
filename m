From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: nautilus asks to install glib-networking to access HTTPS resources
Date: Sun, 21 Oct 2018 17:46:33 +0000
Message-ID: <48789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48789
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Added Nextcloud account to my GOA section in GNOME. Trying to access the DAV resource results in an error "HTTP Error: TLS/SSL support not available, please install glib-networking".

I tried to rebuild the Nautilus with `gnome3.glib-networking` in `buildInputs`, tried to add it in nix-shell - no results. Same error.

### Steps to reproduce
1. `nix run nixpkgs.gnome3.nautilus`
2. Add any davs:// resource

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.75, NixOS, 19.03pre155751.45a419ab5a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2"`
 - channels(kisik21): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48789
