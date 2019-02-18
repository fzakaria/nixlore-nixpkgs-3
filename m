From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Mon, 18 Feb 2019 01:31:30 +0000
Message-ID: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

this makes FHS envs use bubblewrap over Nix's custom `chrootenv.c` which might fix issues such as #33106 but more generally gives us the ability to add many new configuration options with bwrap's added power. Maybe using bwrap will be more stable as well since it seems widely used.

I have tested this by building Yocto images by running bitbake in an FHSUserEnv but I have yet to run steam which is likely the most complicated package that utilizes this.

This comes with fixes from a lot of experience using FHS env for Yocto and attempting to run it in various environments. Namely:

1. `/host/etc` is now `/host-etc` because systemd symlinks `/etc/resolv.conf` to `../run/systemd/resolve/resolv.conf` so keeping `/host-etc` on the same level as `/etc` helps with that.
2. `/etc/pki` is now included so fedora users can get SSL within the env
3. Removing the mount of `/host-etc` (`/host/etc`) and directly bind-mounting all etc files and dirs, then allowing directories of `etc` from the generated rootfs to override the one from the host.

Applications that work:

- [x] `applications/blockchains/mist`
- [x] `applications/editors/android-studio`
- [x] `applications/science/electronics/bitscope`
- [ ] `applications/misc/houdini`
- [x] `applications/misc/lutris`
- [x] `applications/misc/sidequest`
- [ ] `applications/networking/dropbox`
- [ ] `applications/video/lightworks`
- [x] `development/arduino/platformio`
- [x] `games/steam`
- [x] `servers/plex`
- [ ] `build-support/appimage`
- [ ] `tools/package-management/appimage-run`
- [ ] `tools/package-management/conda`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55973
base-commit: ca2910fde8a096e2fc27c4597cc6769b4f254416
