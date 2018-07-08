From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] virtualbox: 5.2.8 -> 5.2.12 (18.03)
Date: Sun, 08 Jul 2018 23:46:16 +0000
Message-ID: <43237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43237
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backports VirtualBox 5.2.12 through cherry-picks since it is required for using under [kernel 4.17](https://github.com/NixOS/nixpkgs/pull/43235).

Furthermore, having up-to-date software like VirtualBox seems like a good idea.

###### Things done

Dogfooding it here!

Tested it works both under 4.14 and 4.17.

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - 🆖 other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ❌ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
 $ nix path-info -S $(nix-build -A virtualbox --no-out-link)
/nix/store/z8l8zpnv502n6yiqhpnyk2a3p9j4w7x9-virtualbox-5.2.12     758515504
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43237
base-commit: e930c685d516bf73cd77fee46862347dca54f00a
