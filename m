From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] colord color management daemon
Date: Thu, 10 Mar 2016 23:03:02 +0000
Message-ID: <13823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13823
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This should bring color management support to NixOS. We might want to enable it by default in GNOME3 and KDE{4,5} -- they have (supposedly) good integration with it and allow users to control it via their control panels. This would benefit even people who don't know anything about color management because it can load color profiles from monitors via EDID. I haven't however tested it in GNOME3/KDE -- instead I use XFCE + xiccd (a helper daemon for DEs without color management support).

Testing procedure:

a) Setup (in DEs this can be done via control panels):
1. Build with this enabled, log in into DE with color management support (or run xiccd)
2. `colormgr import-profile ${colord}/share/color/icc/colord/SwappedRedAndGreen.icc`;
3. `colormgr get-devices`;
4. `colormgr device-add-profile your_device_path imported_profile_path`;
5. `colormgr device-make-profile-default your_device_path imported_profile_path`.

b) Actual test:
1. Open GIMP and some image;
2. Preferences -> Color management;
3. Tick and untick "Attempt to use system color profile", verify that color distorts.

c) Teardown:
1. `colormgr delete-profile imported_profile_path`.

cc @lethalman (GNOME)
cc @ttuegel (KDE, notice that `colord-kde` for KDE4 is broken now)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13823
base-commit: cc53e62644db04ed4536e8bd1b54af1b2ead4d0f
