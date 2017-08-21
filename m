From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cc-wrapper: Newstyle setup vars
Date: Mon, 21 Aug 2017 20:15:11 +0000
Message-ID: <28448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28448
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I suspect this change might be needed for building GCC. I incorporated this into https://github.com/NixOS/nixpkgs/pull/26805, tested https://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk per https://github.com/NixOS/nixpkgs/pull/30882 this is needed, and in https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-346022433 @dezgeg agrees we should be doing this across the board for cross.

Also threw in cleaning up the `CMD` env var, which @edolstra mentioned once, and two missing env vars for more binutils tools.

###### Things done

It's all these changes have been tested tested as part of various PRs. I started a stdenv build of this PR in particular as quick smoke check.

-  [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28448
base-commit: 8b53b2ec2c7ec4d87b8d27df7fe0c85812e29bf5
