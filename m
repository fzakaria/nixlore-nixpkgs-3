From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome-shell, gnome-tweak-tool: Don't propagate python
Date: Sat, 18 Feb 2017 11:38:43 +0000
Message-ID: <22937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22937
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
see https://github.com/NixOS/nixpkgs/issues/21851 for more details.

I don't think it is a good idea to propagate python in `gnome3.gnome-shell` because this leads to issues like in `gnome3.gnome-tweak-tools` (multiple python versions in build env).

The only reason I see for propagating is that `gnome-shell-extension-tool` didn't work in the past. My changes fixes `gnome-shell-extension-tool` without propagating python.

I've also removed the propagated python dependency in `gnome-tweak-tools` because... why not? It still works for me and it is IHMO less error prone.

Are there any downsides? If not we could also remove the `propagatedBuildInputs` in other (gnome specific) derivations.



###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22937
base-commit: 69ea45da63c1e58a9132206df989cafaaa21377e
