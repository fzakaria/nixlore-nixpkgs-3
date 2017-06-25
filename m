From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krfb: add new qtx11extras dependency
Date: Sun, 25 Jun 2017 20:22:17 +0000
Message-ID: <26857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26857
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fixes the build.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This KDE application doesn't seem to want to run outside of a fully-rebuilt system, as seen in https://github.com/NixOS/nixpkgs/pull/24007.  But this at least gets it to build.  :)

I *think* this is likely caused by https://github.com/NixOS/nixpkgs/pull/26336, but haven't finished bisecting to say for sure yet.  So, cc @ttuegel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26857
base-commit: c43a2d392ffbba0e9a4627a69c90dc30189208f9
