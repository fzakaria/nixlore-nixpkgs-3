From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] darcs: Fix build (Use old GHC)
Date: Fri, 03 Apr 2020 01:52:10 +0000
Message-ID: <84155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84155
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix darcs by switching it to an older version of GHC.

This is the seventh or eighth time we've done this.  Past times:
1. da57804fff1d34154fc4d13e0fa02cfc23dcfc32 - d2d8d83f37118153ca92d58acca6ea22dc627fd9?
2. b1ec2a1eb26ecdd6dc93b9b39e63a257c0727e6e - 37f707fd9292ba434d4b53b02ae5ba8d4722310a
3. f0fcaa07b480c884e43ba8c9e4cd3b385dc5ba09 - 73bee7da33187a121ea94189e6d7758f9c2a64a7
4. 21a83ed49b4186f7f4bb0bd39ef17fdced4e786e - #3792 (@peti, @MP2E)
5. 3b8ae5cedce831fd971abd5ac7742bb1a719b5dd - f8d5b67c6192fb7791f10b621f43428503e56db2 (@peti, @MP2E)
6. 3a4ff5fc7e91bd0c26d2622aa6884df49027e0d7 - 3594e34979c5bfc9d6189b0d0c386234451ccf38 (@peti, @peti)
7. ab3a12ed7ee0de4d247a8017151a1bf01829f6f7 - #46707 (@peti, @srhb)


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84155
base-commit: 18b89e7abddc90e8dcdb616c5a6321dd46de7631
