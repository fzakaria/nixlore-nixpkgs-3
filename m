From: "pinkisemils" <pinkisemils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-control-center crashes when connecting to new hidden network.
Date: Wed, 03 Jul 2019 23:32:26 +0000
Message-ID: <64269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64269
X-GitHub-Login: pinkisemils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to connect to a new hidden network with `gnome-control-center` crashes `gnome-control-center`.


### Steps to reproduce
1. Run `gnome-control-center`.
2. Navigate to WiFi settings.
3. Click `Connect to Hidden Network` from the burger menu icon thing.
4. Enter new SSID without selecting a known network.
5. Click `Connect`.
6. Get `free(): invalid pointer`, or `munmap_chunk(): invalid pointer`, or some other seemingly random assertion failure.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173028.7152cb297ad (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173028.7152cb297ad, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64269
