From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curlFull: Add http2Support for darwin
Date: Sat, 27 Jan 2018 18:58:49 +0000
Message-ID: <34339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34339
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives darwin users an easy way to install an HTTP/2-aware build
of curl. Also adds comments explaining the absence of this feature by
default.

###### Motivation for this change

On darwin, `curl` does not contain http2 support by default and this functionality is only accessible via manual overrides. The curlFull target includes all of curl's other features so it should enable http2 as well.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34339
base-commit: 4c6c919a3141b14c3e90607f171e534a82eceeb0
