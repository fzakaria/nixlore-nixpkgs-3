From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Tue, 05 Sep 2017 22:37:12 +0000
Message-ID: <29039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

pkg-config and `autoreconfHook` should always be a `nativeBuildInputs` rather than `buildInputs`. This big PR makes it so in most cases (when grep doesn't fail me). Additionally, we can get rid of the cross hacks to attempt to categorize them, now that it is fixed properly. Post-https://github.com/NixOS/nixpkgs/pull/26805 this *may* actually be necessary to keep the build from failing, too.

###### Things done

https://hydra.mayflower.de/jobset/mayflower/hydra-jobs-cross-rewrite built some of this on linux.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built stdenv on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29039
base-commit: 4e22e88b914ffb63393449c5e20fe8843a7ce93b
