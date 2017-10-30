From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bchunk: fix recent CVEs, simplify installPhase
Date: Mon, 30 Oct 2017 20:24:38 +0000
Message-ID: <31002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31002
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See: https://bugs.gentoo.org/635898, gentoo/gentoo#6094

CVE-2017-15953: https://nvd.nist.gov/vuln/detail/CVE-2017-15953, https://github.com/extramaster/bchunk/issues/2
CVE-2017-15954: https://nvd.nist.gov/vuln/detail/CVE-2017-15954, https://github.com/extramaster/bchunk/issues/3
CVE-2017-15955: https://nvd.nist.gov/vuln/detail/CVE-2017-15955, https://github.com/extramaster/bchunk/issues/4

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31002
base-commit: 07e0c0e0a2f237639600f2a0d62f6eac748b1e6e
