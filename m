From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] valgrind: Add perl as a native build input
Date: Mon, 18 Nov 2019 03:40:36 +0000
Message-ID: <73606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73606
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in #67548 broke cross-compilation not for valgrind, but for
software relying on valgrind at build-time.

###### Motivation for this change

Building `libdrm` through cross-compilation fails.
```
../coregrind/link_tool_exe_linux: line 58: use: command not found
../coregrind/link_tool_exe_linux: line 59: use: command not found
../coregrind/link_tool_exe_linux: line 62: die: command not found
../coregrind/link_tool_exe_linux: line 70: syntax error near unexpected token `$ala'
../coregrind/link_tool_exe_linux: line 70: `    if (length($ala) < 3 || index($ala, "0x") != 0);'
```
This is perl being interpreted by the shell (bash).

Bisecting points to d22b4859a16a3f3e01cf3e6dfaeefc4424ac00cb being the breaking change.

I am not 100% sure that adding perl to both kind of buildInputs is the solution, are there any drawbacks, or dangers to doing so?

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - ✔️ NixOS
   - 🔲 macOS
   - 🔲 other Linux distributions
- 🔲 Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- 🔲 Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- 🔲 Tested execution of all binary files (usually in `./result/bin/`)
- 🔲 Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Ensured that relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* * *

cc @FRidh (who commented on the PR)
cc @Ericson2314 @matthewbauer (usual cross-compiling peeps)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73606
base-commit: 9daa5b7a6d62b69f59017ce7c4f9eb2b0798be1b
