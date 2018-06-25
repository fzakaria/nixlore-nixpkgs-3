From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mouse not configurable on plasma 5.13
Date: Mon, 25 Jun 2018 02:55:29 +0000
Message-ID: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1. Open ```systemsettings5```
2. Go to Input -> Hardware Devices -> Mouse
3. Error message: "The shared library was not found."

Presumably this has to do with the kde mouse functionality now needing libinput - from the plasma 5.13 announcement:

```
The Mouse System Settings page has been rewritten for libinput support on X and Wayland.
```

Cc: @bkchr who has done great work on KDE!

Fix (found by @bkchr) - run ```kbuildsycoca5```, ref https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-402115723

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.2, NixOS, 18.09.git.02ea3cd39d9M (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03pre121670.4cbbecc85db"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42548
