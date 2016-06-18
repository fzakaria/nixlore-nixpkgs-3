From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Skype with qGtkStyle
Date: Sat, 18 Jun 2016 21:25:24 +0000
Message-ID: <16318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16318
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't get skype with gtk theme support.

What I tried:
``` nix
  qt4 = pkgs.qt48Full.override { gtkStyle = true; };

  skype = pkgs.stdenv.lib.overrideDerivation pkgs.skype (attrs: {
    buildInputs = with pkgs.pkgsi686Linux; [gtk-engine-murrine gtk_engines] ++ attrs.buildInputs; # gnome.gtk gnome3.gtk gdk_pixbuf libcanberra_gtk3
  });
```
---
``` shell
$ nixos-version
16.09pre85363.886c03a (Flounder)
$ nix-env --version
nix-env (Nix) 1.11.2
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion 
"16.09pre85363.886c03a"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16318
