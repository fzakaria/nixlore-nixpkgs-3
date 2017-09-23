From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System Shock 2 on Steam doesn't run
Date: Sat, 23 Sep 2017 17:24:34 +0000
Message-ID: <29709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29709
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

System Shock 2 doesn't run. It is packaged in a Wine wrapper. The reason is `libGL.so.1` doesn't have `xcb_unregister_for_special_event`. Perhaps it's time to update Steam runtime that NixOS uses.

### Steps to reproduce

1. Install and run System Shock 2 on Steam.
```
$ tail /tmp/dumps/_stdout.txt
>>> Adding process 31293 for game ID 238210
ERROR: ld.so: object '/home/chronos/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 31382 for game ID 238210
>>> Adding process 31471 for game ID 238210
ERROR: ld.so: object '/home/chronos/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/chronos/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
/home/chronos/.local/share/Steam/steamapps/common/SS2/bin/wineloader: symbol lookup error: /run/opengl-driver-32/lib/libGL.so.1: undefined symbol: xcb_unregister_for_special_event
>>> Adding process 31490 for game ID 238210
Game removed: AppID 238210 "System Shock 2", ProcID 31164 
No cached sticky mapping in ActivateActionSet.
```

## Technical details

* System: 18.03pre116054.a75265924f (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre116054.a75265924f"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29709
