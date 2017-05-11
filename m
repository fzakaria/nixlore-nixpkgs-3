From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sgtpuzzles: fix broken gtk3 file dialog
Date: Thu, 11 May 2017 00:38:21 +0000
Message-ID: <25694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25694
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Start any puzzle (eg. `loopy`) and try to save. The program crash with

    GLib-GIO-ERROR **: No GSettings schemas are installed on the system

###### Things done

Wrap all binaries with XDG_DATA_DIRS prefixed to $GSETTINGS_SCHEMAS_PATH.

Note: I see that's there's quite some variety in how this issue [has been fixed](https://github.com/NixOS/nixpkgs/issues?utf8=%E2%9C%93&q=is%3Aissue%20%20No%20GSettings%20schemas%20are%20installed%20on%20the%20system).

(Some suggest)[https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287562402] using `wrapGAppsHook`? (but that might increase the closure size for simple programs that only need file dialogs?)

Seems less than ideal to have to wrap (almost) every gtk program, at least if it requires writing a fixUp shell code snippet.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)  **\*** Lot's of bin files, tested a few.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25694
base-commit: 42bf19cc04da8c8ba917ec865d9780a75fff9a8a
