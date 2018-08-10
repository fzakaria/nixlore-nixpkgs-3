From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkbvalidate does not consult the services.xserver.xkbDir option
Date: Fri, 10 Aug 2018 10:35:21 +0000
Message-ID: <31138.c412045277@nixpkgs.nixlore.dev>
In-Reply-To: <31138@nixpkgs.nixlore.dev>
References: <31138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31138#issuecomment-412045277
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a module/option that will (hopefully) allow to install a custom layout declaratively.
I found this [post](https://stesie.github.io/2016/08/nixos-custom-keyboard-layout) that describes the basic idea (how to avoid recompiling a ton of packages). I'm trying to inject a whole layout and not just a simple variant but it seems I can't get it right: the file is installed but setxkbmap doesn't load it and provides no helpful information at all.

This is the expression so far, if anyone want to try:
```nix
{ config, lib, pkgs, ... }:

let
  # options
  name = "<custom layout name>";
  description = "<custom layout long description>";
  languages = [ "eng" ];
  filepath = "<path to your layout>";

  xkeyboard_config_custom = lib.overrideDerivation pkgs.xorg.xkeyboardconfig (old: {
    buildInputs = old.buildInputs ++ [ pkgs.automake ];
    postPatch = ''
      # install layout file
      cp ${filepath} symbols/${name}

      # patch makefiles
      ${pkgs.ed}/bin/ed -v symbols/Makefile.am <<EOF
      /symbols_DATA =
      a
      ${name} \\
      .
      w
      EOF
      ${pkgs.ed}/bin/ed -v symbols/Makefile.in <<EOF
      /symbols_DATA =
      a
      ${name} \\
      .
      w
      EOF

      # add layout description
      ${pkgs.ed}/bin/ed -v rules/base.xml.in <<EOF
      /<\/layoutList>
      -
      a
      <layout>
        <configItem>
          <name>${name}</name>
          <_shortDescription>${name}</_shortDescription>
          <_description>${description}</_description>
          <languageList>
            ${lib.concatMapStrings (lang: "<iso639Id>${lang}</iso639Id>\n") languages}
          </languageList>
        </configItem>
        <variantList/>
      </layout>
      .
      w
      EOF
      cp rules/base.xml.in rules/base.evdev.xml.in
    '';
  });

in
{
  nixpkgs.config.packageOverrides = super: {
    xorg = super.xorg // rec {
      xorgserver = super.pkgs.lib.overrideDerivation super.xorg.xorgserver (old: {
        configureFlags = [
          "--enable-kdrive"
          "--enable-xephyr"
          "--enable-xcsecurity"
          "--with-default-font-path="
          "--with-xkb-bin-directory=${super.xorg.xkbcomp}/bin"
          "--with-xkb-path=${xkeyboard_config_custom}/share/X11/xkb"
          "--with-xkb-output=$out/share/X11/xkb/compiled"
          "--enable-glamor"
        ] ++ lib.optional super.stdenv.hostPlatform.isMusl "--disable-tls";

        postInstall = ''
          wrapProgram $out/bin/Xephyr \
            --set XKB_BINDIR "${xkbcomp}/bin" \
            --add-flags "-xkbdir ${xkeyboard_config_custom}/share/X11/xkb"
          wrapProgram $out/bin/Xvfb \
            --set XKB_BINDIR "${xkbcomp}/bin" \
            --set XORG_DRI_DRIVER_PATH ${super.mesa}/lib/dri \
            --add-flags "-xkbdir ${xkeyboard_config_custom}/share/X11/xkb"
          rm -fr $out/share/X11/xkb/compiled
          ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others
            cd "$dev"
            for f in include/xorg/*.h; do # */
              sed "1i#line 1 \"${old.name}/$f\"" -i "$f"
            done
          )
        '';
      });

      setxkbmap = super.pkgs.lib.overrideDerivation super.xorg.setxkbmap (old: {
        postInstall = ''
          mkdir -p $out/share
          ln -sfn ${xkeyboard_config_custom}/etc/X11 $out/share/X11
        '';
      });

      xkbcomp = super.pkgs.lib.overrideDerivation super.xorg.xkbcomp (old: {
        configureFlags = "--with-xkb-config-root=${xkeyboard_config_custom}/share/X11/xkb";
      });
    };
  };

  services.xserver.xkbDir = "${xkeyboard_config_custom}/etc/X11/xkb";
}

```
