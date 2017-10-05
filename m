From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libQt5WebKit.so telescop even when in different user environments ?
Date: Thu, 05 Oct 2017 03:24:30 +0000
Message-ID: <30115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I used to install "user" packages via `nix-env -i`. I now have 4 machines I want to sync the config.
`users.users.<username>.packages = [ pkgs.firefox pkgs.qutebrowser ];` is great but environments look flexible (basically one failed package won't prevent the system rebuild).

I have 2 environments and libQt5WebKit.so seem to telescop but I thought it wouldn't happen in a userenv ? like shouldn't each libQt5WebKit.so be visible only from its environment ?
```
$ nix-env -iA desktopEnv                                                    
installing ‘desktop-env’
building path(s) ‘/nix/store/hcrv15f1583wblwcca54490al32w41lv-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/qjic3lmyxhm896majw4v5m57lfw2amh1-desktop-env/lib/libQt5WebKit.so’ and ‘/nix/store/02szaqrlw7ra7701swb1b2r8kf4p64fv-dev-env/lib/libQt5WebKit.so’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/yvmdp8zggxfx59dc8bhl0zvcg8p72a92-user-environment.drv’ failed with exit code 2
error: build of ‘/nix/store/yvmdp8zggxfx59dc8bhl0zvcg8p72a92-user-environment.drv’ failed
```
### Steps to reproduce
Add these in config.nix
```
      desktopEnv =  buildEnv {
        name = "desktop-env";
        paths = [
          # or xclip
          buku
          dropbox
          haskellPackages.greenclip # todo get from haskell
          libreoffice
          mendeley
          gnome3.nautilus
          gnome3.gnome_control_center
          transmission_gtk
          qtpass
          qutebrowser
          xorg.xev
          xclip
          zathura
          zotero
        ];
      };

      devEnv = with pkgs;buildEnv {
        name = "dev-env";
        paths = [
          gdb
          gitAndTools.git-extras
          mypy
          neovim
          neovim-remote
          nix-prefetch-scripts
          nix-index
          nix-locate
          python3Packages.neovim
          python3Packages.pycodestyle
          qtcreator
          pstree
          slack
          universal-ctags
          zeal
        ];
      };
```
then install both env:
```
nix-env -iA desktopEnv
nix-env -iA devEnv
```
## Technical details

nixos-version=18.03.git.7affa52 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.7affa52acd"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30115
