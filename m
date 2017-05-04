From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] desktopManager service: Add wallpaper options
Date: Thu, 04 May 2017 11:10:43 +0000
Message-ID: <25496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25496
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes won't affect desktop-managers that have set `bgSupport` to `true`.

###### Motivation for this change
I'd like to have my wallpaper stretch across multiple screens. (I'm not using a desktop manager)

###### Things done
This is why I added the `combineScreens` option.
This makes feh use `--no-xinerama` such that the wallpaper is set in the root-window that stretches across multiple monitors.

I also added a `mode` option for completeness, this provides more control on the image scale method.

I set the default values such that existing configurations wont be affected.

###### Feedback
I'm not sure about the name of the `combineScreens` option.
I'd love to receive feedback on this.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  (this is a module change and produces no binaries.)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25496
base-commit: bad72e972d221d4075978974124cbeff09322485
