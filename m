From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 09:42:37 +0000
Message-ID: <15743.c222104973@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222104973
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar any example?
That's not work:

``` nix
      urxvt-with-plugins = with pkgs;
        let
      rxvt_name = builtins.parseDrvName rxvt_unicode.name;

    in symlinkJoin {
      name = "${rxvt_name.name}-with-plugins-${rxvt_name.version}";

      paths = [ rxvt_unicode ] ++ plugins;

      buildInputs = [ makeWrapper ];

      postBuild = ''
        wrapProgram $out/bin/urxvt \
          --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
        wrapProgram $out/bin/urxvtd \
          --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
      '';
    }.override {
        rxvt_unicode = pkgs.stdenv.lib.overrideDerivation pkgs.rxvt_unicode (attrs: {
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
    };
```
