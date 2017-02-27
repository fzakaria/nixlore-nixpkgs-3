From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fractalart service: init, Generate wallpapers
Date: Mon, 27 Feb 2017 06:50:06 +0000
Message-ID: <23231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23231
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add a simple service that will use [FractalArt](https://www.github.com/TomSmeets/FractalArt) to generate a new wallpaper on each boot.

###### Things done
To enable this service add `services.fractalart.enabled = true;` to your configuration.nix

<del>
The wallpaper resolution has to be set manually by using `services.fractalart.width` and `services.fractalart.height`

This is the default
```
services.fractalart.width = 1920;
services.fractalart.height = 1080;
```
</del>

**Edit:**
The service can autodetect your screen resolution.
But you can still use `services.fractalart.width` and `services.fractalart.height` to override this.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23231
base-commit: d95fb5f2ac340b8d5dda8bc36de32c88dbcc6ee3
