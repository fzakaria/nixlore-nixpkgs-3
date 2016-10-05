From: "josefs" <josefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slic3r gui fails
Date: Wed, 05 Oct 2016 18:38:28 +0000
Message-ID: <19271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19271
X-GitHub-Login: josefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I issue:

> slic3r --gui

I get the following error:

Gtk-Message: Failed to load module "overlay-scrollbar"
Gtk-Message: Failed to load module "unity-gtk-module"
Gtk-Message: Failed to load module "canberra-gtk-module"
Can't load '/nix/store/12j8ikqfhxp27bxrd55h2900cb277fzn-perl-OpenGL-0.6703/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/auto/OpenGL/OpenGL.so' for module OpenGL: /nix/store/12j8ikqfhxp27bxrd55h2900cb277fzn-perl-OpenGL-0.6703/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/auto/OpenGL/OpenGL.so: undefined symbol: glWindowPos4dMESA at /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2/lib/perl5/5.22.2/x86_64-linux-thread-multi/DynaLoader.pm line 193.
 at /nix/store/n73gf9sncjrv2aqj4lycd7b5qipvj3dp-slic3r-1.2.9/share/slic3r/lib/Slic3r/GUI/Plater/2DToolpaths.pm line 120.
Compilation failed in require at /nix/store/n73gf9sncjrv2aqj4lycd7b5qipvj3dp-slic3r-1.2.9/share/slic3r/lib/Slic3r/GUI/Plater/2DToolpaths.pm line 120.
BEGIN failed--compilation aborted at /nix/store/n73gf9sncjrv2aqj4lycd7b5qipvj3dp-slic3r-1.2.9/share/slic3r/lib/Slic3r/GUI/Plater/2DToolpaths.pm line 120.
Compilation failed in require at /nix/store/n73gf9sncjrv2aqj4lycd7b5qipvj3dp-slic3r-1.2.9/share/slic3r/lib/Slic3r/GUI.pm line 16.
BEGIN failed--compilation aborted at /nix/store/n73gf9sncjrv2aqj4lycd7b5qipvj3dp-slic3r-1.2.9/share/slic3r/lib/Slic3r/GUI.pm line 16.
Compilation failed in require at (eval 80) line 1.
### Steps to reproduce

See above.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  Distributor ID: Ubuntu
  Description:    Ubuntu 15.10
  Release:    15.10
  Codename:   wily
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  17.03pre93030.548bcd0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19271
