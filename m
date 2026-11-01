From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: install upstream desktop entries in GUI packages without one
Date: Sun, 01 Nov 2026 15:15:41 +0000
Message-ID: <581798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581798
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101151541.O9GluEplgcHG0-U4cq6Uh9m5H9umVbmxfhQrd5h0khw@z>

Many packages install a graphical program, but do not install the desktop entry that upstream supplies in its source. Exposing these in our packages helps:

- show the program in application menus and launchers
- allow desktops to connect the program windows to their icon
- index info from such desktop entries in front-ends like [`nixos-search`](https://search.nixos.org/packages)
- let AppStream files (also see #574149) to refer to the desktop entries through `<launchable type="desktop-id">`

## Packages

### cmake (23)

- [ ] `appimageupdate-qt`: `resources/AppImageUpdate.desktop`
- [ ] `astromenace`: `share/astromenace.desktop`
- [ ] `cask-server`: `server/org.cask.Server.desktop`
- [ ] `cemu-ti`: `gui/qt/resources/linux/cemu.desktop`
- [ ] `clipboard-jh`: `app.getclipboard.Clipboard.desktop`
- [ ] `degate`: `etc/degate.desktop`
- [ ] `dethrace`: `packaging/dethrace.desktop`
- [ ] `doomretro`: `res/doomretro.desktop`
- [ ] `elmerfem`: `ElmerGUI/Application/fi.csc.Elmer.desktop`
- [ ] `ezquake`: `dist/linux/io.github.ezQuake.desktop`
- [ ] `gmic-qt`: `gmic_qt.desktop`
- [ ] `gnudatalanguage`: `doc/gdl.desktop`
- [ ] `guglielmo`: `etc/guglielmo.desktop`
- [ ] `hasciicam`: `share/hasciicam.desktop`
- [ ] `hyperion-ng`: `cmake/linux/desktop/hyperion.desktop`
- [ ] `libfive`: `studio/deploy/linux/Studio.desktop`
- [ ] `limesuiteWithGui`: `Desktop/lime-suite.desktop`
- [ ] `lovr`: `etc/lovr.desktop`
- [ ] `mars`: `resources/marsshooter.desktop`
- [ ] `projectm-sdl-cpp`: `src/resources/projectMSDL.desktop`
- [ ] `sdr-j-fm`: `fmreceiver.desktop`
- [ ] `seer`: `src/resources/seergdb.desktop`
- [ ] `shadps4`: `src/dist/net.shadps4.shadPS4.desktop`

### other (23)

- [ ] `atari800`: `debian/atari800.desktop`
- [ ] `azimuth`: `data/deb/azimuth.desktop`
- [ ] `bzflag`: `data/bzflag.desktop`
- [ ] `cnping`: `freedesktop/com.github.cntools.cnping.desktop`
- [ ] `convertall`: `convertall.desktop`
- [ ] `decker`: `Decker.desktop`
- [ ] `devilspie2`: `devilspie2.desktop`
- [ ] `dopewars`: `dopewars.desktop`
- [ ] `dxx-rebirth`: `d1x-rebirth/d1x-rebirth.desktop`
- [ ] `flowblade`: `flowblade-trunk/installdata/io.github.jliljebl.Flowblade.desktop`
- [ ] `fteqw`: `fteqw.desktop`
- [ ] `gtk-pipe-viewer`: `share/gtk-pipe-viewer.desktop`
- [ ] `inklingreader`: `res/inklingreader.desktop`
- [ ] `lshw-gui`: `src/gui/integration/gtk-lshw.desktop`
- [ ] `magic-vlsi`: `appimage/rsc/magic.desktop`
- [ ] `mesen`: `Linux/appimage/Mesen.desktop`
- [ ] `mrtrix`: `mrview.desktop`
- [ ] `open-vm-tools`: `open-vm-tools/scripts/common/vmware-toolbox.desktop`
- [ ] `pinball`: `pinball.desktop`
- [ ] `scid`: `flatpak/io.github.benini.scid.desktop`
- [ ] `tuxguitar`: `desktop/build-scripts/common-resources/common-linux/share/applications/tuxguitar.desktop`
- [ ] `wxmacmolplt`: `resources/wxmacmolplt.desktop`
- [ ] `xash3d-fwgs`: `scripts/gha/linux/xash3d-fwgs.desktop`

### python (21)

- [ ] `angr-management`: `angr-management.desktop`
- [ ] `blink-qt`: `debian/blink.desktop`
- [ ] `chirp`: `chirp/share/chirp.desktop`
- [ ] `controku`: `controku.desktop`
- [ ] `datalab`: `DataLab.desktop`
- [ ] `frescobaldi`: `linux/org.frescobaldi.Frescobaldi.desktop.in`
- [ ] `grass`: `gui/icons/grass.desktop`
- [ ] `inkcut`: `inkcut/res/inkcut.desktop`
- [ ] `klipperscreen`: `scripts/KlipperScreen.desktop`
- [ ] `manuskript`: `resources/ch.theologeek.Manuskript.desktop`
- [ ] `mopidy`: `extra/desktop/mopidy.desktop`
- [ ] `nagstamon`: `Nagstamon/resources/nagstamon.desktop`
- [ ] `nanovna-saver`: `NanoVNASaver.desktop`
- [ ] `napari`: `binder/Desktop/napari.desktop`
- [ ] `openmvs`: `apps/Viewer/templates/openMVS-Viewer.desktop.in`
- [ ] `pyglossary-gui`: `pkg/pyglossary.desktop`
- [ ] `sasview`: `build_tools/application_metadata/org.sasview.sasview.desktop`
- [ ] `sumo`: `build_config/package/org.eclipse.sumo.desktop`
- [ ] `sumorobot-manager`: `res/sumomanager.desktop`
- [ ] `tribler`: `build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop`
- [ ] `wpgtk`: `wpgtk/misc/wpgtk.desktop`

### rust (10, #601434)

- [x] `furtherance`: `assets/linux/io.unobserved.furtherance.desktop`
- [x] `hyprshell`: `packaging/hyprshell-settings.desktop`
- [x] `mpv-subs-popout`: `share/mpv-subs-popout.desktop`
- [x] `openmeters`: `misc/openmeters.desktop`
- [x] `pw-viz`: `assets/pw-viz.desktop`
- [x] `servo`: `resources/org.servo.Servo.desktop`
- [x] `snx-rs`: `package/snx-rs-gui.desktop`
- [x] `voxtype-vulkan`: `packaging/voxtype-configure.desktop`
- [x] `wayscriber`: `packaging/wayscriber.desktop`
- [x] `wleave`: `sh.natty.Wleave.desktop`

### qmake (5)

- [ ] `engauge-digitizer`: `dev/engauge-digitizer.desktop`
- [ ] `gede`: `AppDir/gede.desktop`
- [ ] `gpsbabel-gui`: `gui/gpsbabel.desktop`
- [ ] `nanovna-qt`: `appimage/default.desktop`
- [ ] `qxmledit`: `install_scripts/environment/desktop/QXmlEdit.desktop`

### go (3)

- [ ] `clyp`: `data/bio.murat.clyp.desktop`
- [ ] `go2tv`: `assets/linux/app.go2tv.go2tv.desktop`
- [ ] `wahay`: `gui/config_files/wahay.desktop`

### meson (1)

- [ ] `gpuvis`: `gpuvis.desktop`

### zig (1)

- [ ] `attyx`: `images/attyx.desktop`

## Exposing desktop entries

Usually, the fix is one line in `postInstall`:
```nix
install -Dm644 path/to/<id>.desktop -t $out/share/applications
```
If the file is a `.desktop.in` template, replace its variables first, for example with `substitute` or `substituteInPlace`. Make sure that `Exec=` and `Icon=` refer to a program and an icon that the package installs. If upstream does not supply a usable file, use `makeDesktopItem` with `copyDesktopItems`.

## How this list was made

- The nix-index database of 2026-11-01 (nixos-unstable) gives 3345 packages with a file in `share/applications`, and 23368 packages with a file in `bin` but no file in `share/applications` in any output.
- 15641 of these 23368 packages evaluate to a derivation (top-level, and the main desktop package sets such as `kdePackages`, `xfce` and `gnome`). 1227 of them have a GUI library or hook in their inputs, for example `gtk3`, `qtbase`, `wrapGAppsHook3`, `SDL2`, `libX11`, `wayland` or `wxwidgets`.
- For the 744 of these packages with a source from GitHub and no `desktopItems`, the repository tree at the packaged revision was searched for `*.desktop` and `*.desktop.in` files. Files in test, example, vendored and plugin directories were ignored.
- 141 packages have such a file upstream. These packages were then removed from the list:
  - 20 packages that install the file as a session in `share/xsessions`, `share/wayland-sessions` or `share/xgreeters` (window managers and greeters).
  - 12 packages that are a variant of a package that has a desktop entry, for example `qbittorrent-nox` or `murmur`.
  - 12 packages where the only file is not a launcher (`NoDisplay=true`, autostart, `Type=Service`, template, or no `[Desktop Entry]`).
  - 8 packages after manual examination (test files, or files for a different program in the repository).
- 89 packages remain. The list shows one file for each package.

Limits of the list:

- Sources that are not on GitHub (GitLab, Codeberg, tarballs) are not in the list yet. 5 GitHub repositories did not give a tree for the packaged revision.
- nix-index contains only packages that Hydra builds for x86_64-linux. Unfree packages and packages that do not build are not in the list.
- The GUI check uses the inputs of the derivation. It does not find programs that get their GUI library in a different way, for example Java and many Electron programs. It can find command-line tools that link `libxcb`, `libGL` or `tk`.
- Some files are for Flatpak, Snap or AppImage builds. Their `Exec=` and `Icon=` values can be different from what the package installs.
- A file in the tree can be for a different program in the same repository, or for a part of the program that the package does not build. Examine each file before you install it.

Assisted-by: Claude:claude-opus-5-5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581798
