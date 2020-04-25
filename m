From: "amanjeev" <amanjeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] Pkg jetbrains toolbox
Date: Sat, 25 Apr 2020 18:57:26 +0000
Message-ID: <86020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86020
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This is a WIP PR. I have opened this for the possibility of the help I need.

###### Motivation for this change

Addition of JetBrains Toolbox App that can alternatively manage IDE installations and licenses.

However, I am not sure why this change gives me an error after installation:
```
$ jetbrains-toolbox
Failed to execute process '/home/<user>/.nix-profile/bin/jetbrains-toolbox'. Reason:
The file '/home/<user>/.nix-profile/bin/jetbrains-toolbox' does not exist or could not be executed.
```
When I run the following to "install"
```
$ nix-env -f $NIXPKGS -iA jetbrains.toolbox

installing 'jetbrains-toolbox-1.17.6802'
these derivations will be built:
  /nix/store/sqjk9a9csv2slp66v131abvm6mpp2mrg-jetbrains-toolbox-1.17.6802.drv
building '/nix/store/sqjk9a9csv2slp66v131abvm6mpp2mrg-jetbrains-toolbox-1.17.6802.drv'...
unpacking sources
unpacking source archive /nix/store/7pzqm132hvafgl3npfma47bnil4fha11-jetbrains-toolbox-1.17.6802.tar.gz
source root is jetbrains-toolbox-1.17.6802
setting SOURCE_DATE_EPOCH to timestamp 1586948045 of file jetbrains-toolbox-1.17.6802/jetbrains-toolbox
patching sources
Empty patchPhase
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bn6mxb656ms8cp6c02jfiy9ydxcamqbx-jetbrains-toolbox-1.17.6802
shrinking /nix/store/bn6mxb656ms8cp6c02jfiy9ydxcamqbx-jetbrains-toolbox-1.17.6802/bin/jetbrains-toolbox
strip is /nix/store/nyhj00w339gk2gaj3faz70gjrnbmam8v-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bn6mxb656ms8cp6c02jfiy9ydxcamqbx-jetbrains-toolbox-1.17.6802/bin
patching script interpreter paths in /nix/store/bn6mxb656ms8cp6c02jfiy9ydxcamqbx-jetbrains-toolbox-1.17.6802
checking for references to /build/ in /nix/store/bn6mxb656ms8cp6c02jfiy9ydxcamqbx-jetbrains-toolbox-1.17.6802...
building '/nix/store/hqp069y56ik9dsf9c95wgf7qhcc1f3fb-user-environment.drv'...
warning: skipping dangling symlink '/nix/store/srrmmkb8nh8fa6a9fjv0prv8gcf0c0h2-user-environment/bin/mullvad-problem-report'
created 2135 symlinks in user environment
```
###### Things done (N/A for this PR)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86020
base-commit: 95b9c99f6d091273572ff1ec62b97b6ad3f68bdf
