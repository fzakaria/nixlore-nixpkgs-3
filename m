From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefox: fix gnome printing dialog crash
Date: Fri, 05 May 2017 02:15:46 +0000
Message-ID: <25518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25518
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

wrapGappsHook was insufficient to fix a firefox (and firefox-bin) crash
when opening a print dialog without passing gsettings_desktop_schemas

See #24880 for more discussion.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25518
base-commit: 7c283b44c989ffb75ee27f2d41b79933cca0b515
