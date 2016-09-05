From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre: 2.64.0 -> 2.66.0
Date: Mon, 05 Sep 2016 07:43:24 +0000
Message-ID: <18311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18311
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Update to 2.64.0 to 2.66.0
2. Get rid of embedded python modules in favour of upstream
3. Privacy settings (based on patches from Debian)

I understand item 3 could be controversial, so I'm open to moving that to a separate PR.

**NOTE**: calibre segfaults on exit (for 2.64, 2.66 and 2.66 with patches) for me, but it doesn't seem to cause any bad behaviour.
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18311
base-commit: 47e6d7d88cd1dba06ce0fe8fbf810c9439c1c13f
