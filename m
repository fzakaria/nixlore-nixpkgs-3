From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Sat, 30 Sep 2017 14:19:11 +0000
Message-ID: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

So that lua packages can override it without having to resort to setting makeFlagsArray in preBuild.

See discussion at https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142004420.

@orivej So this is untested (I only tested building a few select lua packages), but it seems like the `// attrs` (line 16) means that anything use buildLuaPackage will be able to override/set `makeFlags` just by setting it? Is this something like what you wanted? If not of course feel free to discard and close, or otherwise modify/fix.

cc @wyvie from `git blame`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29954
base-commit: f7ba92bfa3437efc84becce14a132a9da78b6882
