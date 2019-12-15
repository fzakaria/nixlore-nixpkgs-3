From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pango: fix build on darwin
Date: Sun, 15 Dec 2019 23:19:37 +0000
Message-ID: <75727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75727
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See: https://hydra.nixos.org/build/108289330

Fixes https://github.com/NixOS/nixpkgs/issues/75748

harfbuzz upstream enables CoreText by default on darwin https://github.com/harfbuzz/harfbuzz/blob/80762cc4d0663a9ca465e94e73424e3b352de24c/CMakeLists.txt#L41
Should we set `withCoreText ? stdenv.isDarwin` in the harfbuzz expression? https://github.com/NixOS/nixpkgs/blob/52e9024849420f9727bac13f073db5b9bec9af7b/pkgs/development/libraries/harfbuzz/default.nix#L4

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @raskin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75727
base-commit: debca548f928c23d4dcb8d66098ceba693f14982
