From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't owerride wrapper
Date: Fri, 27 May 2016 08:15:25 +0000
Message-ID: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
``` nix
    packageOverrides = pkgs: rec {
      urxvt = pkgs.stdenv.lib.overrideDerivation pkgs.rxvt_unicode (attrs: {
        src = pkgs.fetchgit {
          url = "https://github.com/spudowiar/rxvt-unicode.git";
          rev = "d6732943f1e79f09fa1bd86dbeb4e02a06bdfc18";
          sha256 = "0vhg9jmfx8c66h1p6mxa0nd7bpddphrhil0kdlm3asd6kf30zwwl";
          fetchSubmodules = true;
        };
        preConfigure = ''
          mkdir -p $terminfo/share/terminfo
          configureFlags="--with-terminfo=$terminfo/share/terminfo --enable-256-color --enable-24-bit-color --enable-combining --enable-fading --enable-font-styles --enable-iso14755 --enable-keepscrolling --enable-lastlog --enable-mousewheel --enable-next-scroll --enable-perl --enable-pointer-blank --enable-rxvt-scroll --enable-selectionscrolling --enable-slipwheeling --disable-smart-resize --enable-startup-notification --enable-transparency --enable-unicode3 --enable-utmp --enable-wtmp --enable-xft --enable-xim --enable-xterm-scroll --disable-pixbuf --disable-frills"
          export TERMINFO=$terminfo/share/terminfo # without this the terminfo won't be compiled by tic, see man tic                                                                     
          NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${pkgs.freetype}/include/freetype2"
          NIX_LDFLAGS="$NIX_LDFLAGS -lfontconfig -lXrender "
          mkdir -p $out/lib/perl5
          ln -s $out/{lib/urxvt,lib/perl5/site_perl}
        '';
      });
      urxvt-with-plugins = pkgs.rxvt_unicode-with-plugins.override {                                          
        rxvt_unicode = urxvt;
      };

```
```
 # nixos-rebuild switch
error: attribute ‘override’ missing, at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/pkgs/applications/misc/rxvt_unicode/wrapper.nix:4:10
```
### Steps to reproduce

try to install `rxvt_unicode-with-plugins` with custom `rxvt_unicode`.
## Technical details
```
root@hackbook [11:11:52 AM] [~]  
-> # nixos-version 
16.09pre83955.cc41cb3 (Flounder)
root@hackbook [11:13:29 AM] [~]  
-> # nix-env --version
nix-env (Nix) 1.11.2
root@hackbook [11:13:49 AM] [~]  
-> # nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre83955.cc41cb3"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15743
