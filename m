From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waifu2x-converter-cpp: 5.2.4 -> 5.3 + OpenCL support
Date: Fri, 05 Jul 2019 12:52:11 +0000
Message-ID: <64345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64345
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also with working tests and version info.

###### Motivation for this change

OpenCL allows the program to run on AMD GPUs.

###### Things done
`nix path-info -S`:
```
/nix/store/jla4yvh2wsrprfbm4wkrkakk0k62s91s-waifu2x-converter-cpp-5.2.4   199550760
/nix/store/flywi3hjjygvldcsx3ljgqkbx2dz4gsn-waifu2x-converter-cpp-5.3     199771712
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64345
base-commit: 88c2586958f4aba99f5ad115bbf0adfb0a17282b
