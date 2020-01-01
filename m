From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Wed, 01 Jan 2020 16:46:12 +0000
Message-ID: <76787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Ready for final testing :)
On my setup I've successfully tested `sway`, `swayidle`, `swaylock`, and `cage`.

`nix-review`:
```
8 package were build:
cage sway sway-unwrapped swayidle swaylock swaylock-fancy waybar wlroots
```
TODOs:
- [x] Testing (also e.g. waybar and cage)
- [x] Squash the RC commits before merging
- [x] The default terminal was replaced with Alacritty (needs to be reflected in the module, we probably have to keep urxvt for backwards compatibility)
- [x] Check compatibility with wayfire (https://github.com/NixOS/nixpkgs/pull/76759)
  - **Doesn't build with wlroots 0.9.1 yet**
- [x] Fix the cage build / request a new upstream release:
  ```
  builder for '/nix/store/2az706idl7hd63yfhlvr66vsn6q75yp1-cage-0.1.1.drv' failed with exit code 1; last 10 log lines:
      wlr_data_device_manager_destroy(data_device_mgr);
      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      wlr_data_device_manager_create
    ../cage.c:385:2: error: implicit declaration of function 'wlr_compositor_destroy'; did you mean 'wlr_cursor_destroy'? [-Werror=implicit-function-declaration]
      wlr_compositor_destroy(compositor);
      ^~~~~~~~~~~~~~~~~~~~~~
      wlr_cursor_destroy
    cc1: all warnings being treated as errors
    [4/9] Compiling C object 'cage@exe/output.c.o'.
    ninja: build stopped: subcommand failed.
  ```
  WIP: `master` is fine and I've requested a new release: https://github.com/Hjdskes/cage/issues/107
  -> Will use master for now.

Will be done late in a separate PR:
- [ ] [Grimshot](https://github.com/swaywm/sway/blob/8ffa3cf43906fa95c127c01b751590e77c7bf695/contrib/grimshot) (should we ship the dependencies by default?)
  - Extra tools in `contrib/` aren't installed by default but we could e.g. create an additional package like `sway-contrib`. (or sway-tools, sway-extras, etc.).
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76787
base-commit: 88235d99a484c18a15d573b51520e61d52775fb1
