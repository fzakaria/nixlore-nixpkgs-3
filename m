From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] esy: init at 0.6.2 WIP
Date: Thu, 23 Apr 2020 01:09:49 +0000
Message-ID: <85835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85835
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A work-in-progress packaging of the [esy](esy.sh) package manager, by building on #65098 and https://github.com/esy/esy/pull/994.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Issues to be solved

While the binary seems to work fine, there are some issues. The largest of which is that `esy` doesn't seem able to compile `ocaml` (under NixOS), which I think will be resolved when https://github.com/esy-ocaml/ocaml/commit/1667562d3f6e8ff8d5703b206b43f7a083d6770d hits the npm package registry (I tried *really* hard to just use local version of `esy-ocaml/ocaml`, switching to the latest `4.8.1000+esy` branch, and editing the `package.json` of [what I was trying to compile](https://github.com/esy-ocaml/hello-reason/), but this just made the dependency resolver scream at me - I think it's very broken). As a result, I was unable to get this build of `esy` to build a single package (as it first needs to bootstrap the `ocaml` compiler), suggesting that more work is needed.

`esy` version 0.6.4 is out, but using this version causes complaints about `esy.lock` being corrupt on everything I tried - initially, I thought this was just that the format of `esy.lock` changed in a non-compatible way, but strangely when I tried version 0.6.4 on Arch Linux (by updating the PKGBUILD on the AUR) and it had no such issue. Fortunately, 0.6.2 doesn't seem to invalidate existing `esy.lock` directories. I wasn't able to package 0.6.3 easily because its `package.json` doesn't seem to be on the npm registry.

It might also be necessary to get some binaries (`gnum4`, `coreutils`, etc.) into the `PATH` used by `esy` when it builds too, but adding this to `buildInputs`/`propagateBuildInputs` doesn't seem to work (though strangely when I ran `esy` inside `nix-shell -p gnum4` it was somehow able to find `m4`).

cc @Zimmi48 @kamilchm @anmonteiro

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85835
base-commit: 9409f5ba2d4d5350de161aedebd5ba0c6d3bf9f7
