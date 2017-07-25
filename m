From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firejail: 0.9.44.10 -> 0.9.48
Date: Tue, 25 Jul 2017 12:39:43 +0000
Message-ID: <27639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27639
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update and fix #24542 and netblue30/firejail#1098: When a Firejail profile uses a whitelist it is necessary to whitelist `~/.nix-profile` as well. However because `~/.nix-profile` is a symlink to the Nix store which is owned by root, by default Firejail does not read it. In Firejail version 0.9.46 the option `follow-symlink-as-user` was introduced to address this problem.

###### Things done

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc @lheckemann @tilpner @tex @r-raymond @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27639
base-commit: 27e9372d8ca55f7004ff2c12f74ca45c8af46979
