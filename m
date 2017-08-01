From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radicale: update to version 2
Date: Tue, 01 Aug 2017 04:14:16 +0000
Message-ID: <27826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It has been long overdue for a radicale update, this PR does that. I also modified the test to work, it seemed to be disabled for not working.

###### <s>ToDo</s>Done: Backwards-compatibility
The 2.x releases of radicale are NOT backwards compatible. There should be two derivations for `radicale1` and `radicale2`, while `radicale = radicale2`. To not mess with previously working radicale setups, there should be a `package` option for the radicale module, defaulting to `radicale1` if `systemVersion <= 17.03` and `radicale2` otherwise. Users can then manually upgrade to 2.x by setting `package = radicale2`, adjusting the config and following the [official guide for migration](http://radicale.org/1to2/). This should be added to the release notes.

Edit: This has been done

###### Things done

I have been running this version for a few days now and haven't run into any problems.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27826
base-commit: 5bc183ebf868b32b599692a3b651a39d8a97dee3
