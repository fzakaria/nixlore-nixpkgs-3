From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mumble fails to build
Date: Mon, 22 Apr 2019 09:30:55 +0000
Message-ID: <60013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60013
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hydra log:
https://hydra.nixos.org/build/92486838
```
In file included from BanEditor.cpp:36:0:
Global.h:142:11: error: expected ',' or '...' before '(' token
 #define g (*Global::g_global_struct)
           ^
compilation terminated due to -Wfatal-errors.
```

This might be related to this upstream issue:
https://github.com/mumble-voip/mumble/issues/3617

I tried to apply the PR fixing the above issue but the patch is on master and therefore can't be applied directly to 1.2.19 without conflicts

### Steps to reproduce

`nix-build -A mumble` on latest nixpkgs master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60013
