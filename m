From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncplay: 1.5.5 -> 1.6.0
Date: Sun, 11 Nov 2018 00:47:53 +0000
Message-ID: <50213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixes #49928

Switched to python3 as per `syncplay-server` output
```
Traceback (most recent call last):
  File "/nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/bin/.syncplay-server-wrapped", line 13, in <module>
    raise Exception("You must run Syncplay with Python 3.4 or newer!")
Exception: You must run Syncplay with Python 3.4 or newer!
```
Currently appears to work correctly now.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50213
base-commit: e888a997d0234d554cdf255743f2551c47221608
