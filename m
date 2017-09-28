From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] platformio: 2.10.3 -> 3.4.1
Date: Thu, 28 Sep 2017 23:33:57 +0000
Message-ID: <29911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29911
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`platformio` was too old to build https://github.com/arendst/Sonoff-Tasmota 

bump as deps:
  pyserial: 2.7 -> 3.4
  semantic_version: 2.4.2 -> 2.6.0

add patch for fixing broken PYTHONPATH detection function. Without this patch the chrooted platformio will crash when forking itself and trying to `import requests` afterwards. We know how the search path looks like because we prepare it in the `.platformio-wrapped` executable.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] split commit
# Broken Deps
- [x] Octoprint - pinned deps
- [x] Tiros - equires requests2, seems to have never built correctly
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29911
base-commit: 761a12f8b5d7326fcddc7c17559ff8ee820980ea
