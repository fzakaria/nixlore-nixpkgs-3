From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixes `stripDirs` use after signature change
Date: Sun, 08 Jul 2018 02:43:59 +0000
Message-ID: <43169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43169
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since a1cdc2011ed049cf8a7a0f2f7909d401dc8d9457, `stripDirs` now takes an addition prefixed parameters, the strip command to run.

It turns out, there were two additional users of `stripDirs` inside the whole of `<nixpkgs>`, they are `openjdk` and `stage-1.nix`. The way the command was changed made it so that the stripping *wasn't done anymore*.

This adds `$STRIP` as the first parameter to `stripDirs`, which I believe makes it equivalent to its older behaviour.

###### Testing done

 * Using `mobile-nixos`, which has the same `stage-1` steps changed here, a `boot.img` was reduced from 17M to 9M.
 * Ran `nixos/tests/boot-stage1.nix`
 * `jar` from `openjdk8` runs... (don't have more extensive tests I know of)
 * Currently building `openjdk10`

`nix-path-info -S` Before:
```
/nix/store/bmz3h4vb4f7h5v1qwk72hgibvflmx9k0-openjdk-8u172b11      327843824
/nix/store/qwzms0kzmpjgfb8d43wja3nvvmznyx0q-openjdk-10.0.1-b10    708972096
```
`nix-path-info -S` After:
```
/nix/store/9rzm9xmq7harjjc4c6rjlp7q0hrnf2ml-openjdk-8u172b11      327843072
/nix/store/8ilbvds7rmkgs1mmmrmnnqa0pqlb7gwa-openjdk-10.0.1-b10    708962000
```
###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ❌ other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ❌ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ❌ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

 * cc @edolstra this affects stage-1
 * cc @Ericson2314 due to changes to the behaviour of `stripDirs`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43169
base-commit: 784f543cb766ef9c8e7e31e107d7c79d0fc4bf64
