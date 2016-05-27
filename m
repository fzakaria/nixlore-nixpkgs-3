From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spaceFM's su, sudo and sudo
Date: Fri, 27 May 2016 15:00:23 +0000
Message-ID: <15758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15758
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nix's usage of spaceFM's _--with-preferable-sudo_ is both incorrect and outdated:

**Incorrect:** The flag allows customizing the graphics su (gksu), not the terminal su. But the .nix has _--with-preferable-sudo=${pkgs.sudo}/bin/sudo_.

**Outdated:** Since 1.0.4, spaceFM has two configurable entries in _/etc/spacefm/spacefm.conf_ for setting the su options: _terminal_su_ and _graphical_su_.

See relevant [release news section](http://ignorantguru.github.io/spacefm/news.html#1.0.4) for further details.
### Steps to reproduce

Right-click a file and Left-click _Open -> Edit As Root_ . Note the error.
### Suggestion

Drop the usage of _--with-preferable-sudo_ altogether. Allow per-user override of _/etc/spacefm/spacefm.conf_, or a system wide, package specific option to define _spacefm.conf_ in _configuration.nix_.
## Note

Note that since the spacefm package already provides it's own default _spacefm.conf_, the following doesn't work:

```
  environment.etc."spacefm/spacefm.conf" = {
    mode = "0644";
    text = ''
      # spacefm.conf
      # This file affects all users of SpaceFM on this system.

      # Documentation: /usr/share/doc/spacefm/spacefm-manual-en.html#programfiles-etc
      # http://ignorantguru.github.io/spacefm/spacefm-manual-en.html#programfiles-etc

      # tmp_dir must be a root-protected user-writable dir like /tmp
      # ALL users must be able to write to this dir.
      # tmp_dir must NOT contain spaces or special chars - keep it simple
      tmp_dir=/tmp

      # Specify an absolute path to an additional terminal su or sudo program:
      terminal_su=${pkgs.sudo}/bin/sudo

      # Specify an absolute path to an additional graphical su program:
      graphical_su=${pkgs.gksu}/bin/gksu
    '';
  };
```

Also, recompiling the broken _--with-preferable-sudo_ flag with the following in _configuration.nix_:

```
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      spaceFM = pkgs.stdenv.lib.overrideDerivation pkgs.spaceFM (oldAttrs : {
        configureFlags = [
          "--with-bash-path=${pkgs.bash}/bin/bash"
          "--with-preferable-sudo=${pkgs.gksu}/bin/gksu"
        ];
      });
    };
  };
```

Will also fail since without a correct terminal su, spacefm will refuse to use the graphical su. As such, it's necessary to add a postInstall to the package that either deletes _$out/etc_ altogether, or inserts the correct values into spacefm.conf.
## Technical details
- System: _NixOS 16.03.847.8688c17 (Emu)_
- Nix version: _nix-env (Nix) 1.11.2_
- Nixpkgs version: _16.03.847.8688c17_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15758
