From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre: remove references to podofo to reduce closure size
Date: Wed, 07 Nov 2018 05:28:01 +0000
Message-ID: <49856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49856
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This reduces the closure size (on 18.09) from ~841 to ~833 MiB; not a _huge_ win, but given that every other library in Calibre has a `lib`/`dev` output, probably worth doing?
```
$ nix path-info -S /nix/store/k3mhm3a85r6x7xml9aab261mfxw8kgiv-calibre-3.30.0
/nix/store/k3mhm3a85r6x7xml9aab261mfxw8kgiv-calibre-3.30.0	  882307120
$ nix path-info -S /nix/store/gqpz53zbc90v70x8kq9smng61nh18q6a-calibre-3.30.0              
/nix/store/gqpz53zbc90v70x8kq9smng61nh18q6a-calibre-3.30.0	  874079880
```
In order to do this, we split `podofo` into multiple outputs (since `podofo.dev` has references to a bunch of `-dev` libraries itself, we need to split it into its' own output).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @domenkozar @pSub @AndersonTorres (maintainers of calibre)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49856
base-commit: 50602de85e3da378e6ccc449a2a75bc5b5da7d9b
