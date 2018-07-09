From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert removal of `linux_testing_bcachefs` from "linux: remove versions unmaintained upstream"
Date: Mon, 09 Jul 2018 15:33:13 +0000
Message-ID: <43257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43257
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert removal of `linux_testing_bcachefs` from "linux: remove versions unmaintained upstream"

This reverts parts of commit 298e170b36b79f4c6b19816a7abbf8392a490840.

###### Motivation for this change

Some users were relying on `linux_testing_bcachefs` to build and boot their systems:

 * Fixes #43253
 * https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/tasks/filesystems/bcachefs.nix

This commit is a `git revert --no-commit 298e170b36b79f4c6b19816a7abbf8392a490840` with careful work to only pick back the relevant bits.

I have not personally tested this other than evaluating and compiling. I am assuming it will work since this is a revert. Furthermore, I am not dogfooding this.

Finally, I'm not 100% sure of the reason for removing `linux_testing_bcachefs` in 18.03. If there is any reason not to put it back, close this. I have made the fix mainly because I could.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ❌ other Linux distributions
- ❌ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ❌ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Size impact should be minimal, probably nil when comparing to what the size was before the removal.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43257
base-commit: d1eac656008299259bd1028db7081288ca23a830
