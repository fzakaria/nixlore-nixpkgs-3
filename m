From: "xrvdg" <xrvdg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sat, 13 Jan 2018 22:01:54 +0000
Message-ID: <33838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838
X-GitHub-Login: xrvdg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On the current head 'addEnvHooks' doesn't seem to be available in 'preHook'.
This patch tries to stay as close as the original by moving the code to
'setupHook' and changing the ln options.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
-  [ ? ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
   - Packages that depend on this are already broken, but that is something for a different issue.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33838
base-commit: 1a54596d50615e60f14a0e7bb7012dff87609fa2
