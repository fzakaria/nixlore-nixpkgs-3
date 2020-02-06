From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cant build go package "hover" due to external lib
Date: Thu, 06 Feb 2020 22:24:13 +0000
Message-ID: <79394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79394
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to build a derivation for [hover](https://github.com/go-flutter-desktop/hover#hover---run-flutter-apps-on-the-desktop-with-hot-reload) to build mobile flutter apps on desktop without a emulator!.
I'm stuck on this for a couple of days but I can't realized what I'm missing :disappointed: 
Draft PR: https://github.com/NixOS/nixpkgs/pull/79252

**To Reproduce**
Steps to reproduce the behavior:
```bash
nix-build -A hover
```

**Expected behavior**
Build the derivation

**Screenshots**
![image](https://user-images.githubusercontent.com/7820865/73983674-b222fe00-4915-11ea-9ebe-3e5bc7ed70d4.png)


**Additional context**
I realized that I need the libflutter_engine embedder from google, that you can get it [here](https://github.com/flutter/flutter/wiki/Custom-Flutter-Engine-Embedders), so in derivation I downloaded this lib, but it looks like it is not right the way I add to `LD_LIBRARY_PATH`.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(greg): `"home-manager, nixos-20.03pre210233.d1ba7dae91d"`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79394
