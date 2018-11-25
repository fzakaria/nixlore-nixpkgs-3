From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv4: init at 4.0.0
Date: Sun, 25 Nov 2018 14:11:53 +0000
Message-ID: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/opencv/opencv/wiki/ChangeLog#version400

###### Things done

The following succeeds:
```
nix-build -E \
  'let pkgs = import ./. {}; \
   in pkgs.opencv4.override { \
       enableIpp = true; \
       enableUnfree = true; \
       enablePython = true; \
       enableGtk3 = true; \
       enableVtk = true; \
       enableFfmpeg = true; \
       enableGStreamer = true; \
       enableTesseract = true; \
       enableTbb = true; \
       enableGPhoto2 = true; \
       enableDC1394 = true; \
       enableDocs = true;\
     }' 
```
If I `enableOvis` the build fails on https://github.com/opencv/opencv/issues/12851.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51027
base-commit: 57febcf7eb83d5420246dfd6c1891e2b7629300b
