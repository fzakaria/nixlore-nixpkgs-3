From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vlc: fix GLib-GIO-ERROR rg.gtk.Settings.FileChooser
Date: Wed, 18 Dec 2019 02:41:53 +0000
Message-ID: <75851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When clicking on the "Media -> Open File ..." item in the GUI VLC player, the player crashes with the following error.
```
(vlc:22800): GLib-GIO-ERROR **: 10:08:13.004: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'
Trace/breakpoint trap (core dumped)
```
Adding `wrapGAppsHook` to the `nativeBuildInputs` resolves the issue and allows users to select a file.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) (no tests exist)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`

  The following derivation could not be built.

  ```
  builder for '/nix/store/13qb5yp1v9r4cpabhxipqqxfkl51bqsj-InstallNDISDK_v4_Linux.tar.gz.drv' failed with exit code 1; last 10 log lines:
  
    https://ndi.tv/sdk/
  
    Once you have downloaded the file, please use the following command and
    re-run the installation:
  
    nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz
  
    ***
  cannot build derivation '/nix/store/0b072a09k16rgz7kaipppp626dvh1r3k-ndi-4.drv': 1 dependencies couldn't be built
  cannot build derivation '/nix/store/xzg1xvx23zfai55rm596p4y842s50rvm-obs-ndi-4.7.1.drv': 1 dependencies couldn't be built
  cannot build derivation '/nix/store/2jpgmzlvjpwazj7mf3l4zi6psln7jjxd-env.drv': 1 dependencies couldn't be built
  ```
  The `nix-review` command generated the following report.

  ```
  Result of `nix-review` [1](https://github.com/Mic92/nix-review)
  <details>
    <summary>1 package failed to build:</summary>
  
    - obs-ndi
  </details>
  <details>
    <summary>16 package were built:</summary>
  
    - cantata
    - elisa
    - libsForQt5.phonon-backend-vlc
    - libsForQt5.vlc
    - megaglest
    - minitube
    - netease-cloud-music
    - obs-linuxbrowser
    - obs-studio
    - obs-wlrobs
    - pympress
    - python27Packages.python-vlc
    - python37Packages.python-vlc
    - python38Packages.python-vlc
    - strawberry
    - tribler
  </details>
  ```
- [x] Tested execution of all binary files (usually in `./result/bin/`)

  All run except the wrapper, which seems to attempt to call the wrong subwrapper. Potentially it should be calling `.vlc-wrapped` instead of `.vlc-wrapper`

  ```
  $ ./vlc-wrapper
  /nix/store/d57y6sgrxyl3zviyhvg30p7v4rc0dc1k-vlc-3.0.8/bin/.vlc-wrapper: No such file or directory
  ```
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date (does not seem to have any documentation)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

No maintainers specified in the .nix file, but the following contributor approved the last VLC PR.

cc @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75851
base-commit: 9faa37cfdf30bd740c6275f507b8719bb48d3433
