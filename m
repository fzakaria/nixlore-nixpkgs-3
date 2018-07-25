From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Wed, 25 Jul 2018 05:16:12 +0000
Message-ID: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[rules_typescript](https://github.com/bazelbuild/rules_typescript/blob/a8bc2ee4db7dc85aeeb42983aafd0a6dee5a4623/internal/build_defs.bzl#L67-L77) invokes a shell without passing the `use_default_shell_env=True` and this ends up not using the [custom bash](https://github.com/NixOS/nixpkgs/blob/0d8076b99cce5c6638abeb28153c42f698e1bc18/pkgs/development/tools/build-managers/bazel/default.nix#L52-L75) that we create for Bazel.

This PR patches [runfiles.bash](https://github.com/bazelbuild/bazel/blob/fe187cb2d5dde1448500201eb762b161a5fa238e/tools/bash/runfiles/runfiles.bash) to include the `defaultShellPath` that we create to the known PATH.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

closes #43955

cc @mboes @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44079
base-commit: 52e7494186d336c4d413c6a7081a387740a02b3d
