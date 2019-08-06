From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Update vulkan packages
Date: Tue, 06 Aug 2019 22:58:03 +0000
Message-ID: <66238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66238
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
saw rryantm was trying to update a vulkan package, closes #66178  :)

Actions:
 - updated the vulkan-* to latest sdk/version release.
   - Removed search path patch, as the upstream package added one
 - updated glslang to latest release
    - fixed typo in override
 - updated spirv-headers to use latest release (instead of inheriting spriv-tools version)
    - this is okay as long as header is more up-to-date than spirv-tools
 - updated spirv-tools

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Ralith

closes #66178

airwave seems to be broken on master, investigating libretro.mame
```
[521 built (2 failed), 836 copied (7744.7 MiB), 1798.9 MiB DL]
error: build of '/nix/store/m1hvd3jy8h3pf3mnpbcsvk570xr7m5id-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66238
2 package failed to build:
airwave libretro.mame

71 package were build:
curseradio deepin.dde-file-manager deepin.deepin-movie-reborn dolphinEmuMaster glslang gnome-mpv kodiPlugins.steam-launcher libretro._4do libretro.beetle-pce-fast libretro.beetle-psx libretro.beetle-saturn libretro.bsnes-mercury libretro.desmume libretro.dolphin libretro.fba libretro.fceumm libretro.gambatte libretro.genesis-plus-gx libretro.higan-sfc libretro.mgba libretro.mupen64plus libretro.nestopia libretro.parallel-n64 libretro.picodrive libretro.ppsspp libretro.prboom libretro.quicknes libretro.reicast libretro.scummvm libretro.snes9x libretro.snes9x-next libretro.stella libretro.vba-m libretro.vba-next linux-steam-integration lutris lutris-free lutris-unwrapped mpc-qt mpv mpv-with-scripts pipelight playonlinux plex-media-player python27Packages.mpv python37Packages.mpv renderdoc retroarch retroarchBare rpcs3 spirv-headers spirv-tools steam steam-run steam-run-native steamcmd vkquake vulkan-headers vulkan-loader vulkan-tools vulkan-validation-layers wine wineStaging wineStable winePackages.staging wineUnstable wineWowPackages.base wineWowPackages.full wineWowPackages.staging wineWowPackages.unstable winetricks
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66238
base-commit: f6c363f81dbc43e02f16703620cb5315f66559e9
