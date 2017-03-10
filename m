From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angband: Fix build by enabling stats frontend.
Date: Fri, 10 Mar 2017 06:40:48 +0000
Message-ID: <23692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23692
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Angband currently fails to build from source, since the C source generated in the absence of any frontend modules fails -pedantic (which is forced by its ./configure).
I work around this by enabling the stats frontend, which has the side effect of providing slightly more features. This change does not introduce any additional dependencies.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23692
base-commit: b36ee3d387b7ec6b4bfe3bd7c130806c4b1bbfa8
