From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: needs packaging: Eclipse Memory Analyzer
Date: Fri, 26 Jun 2020 08:54:58 +0000
Message-ID: <43611.c650069060@nixpkgs.nixlore.dev>
In-Reply-To: <43611@nixpkgs.nixlore.dev>
References: <43611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43611#issuecomment-650069060
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have a local config that almost works. Reviewing some reports inside Eclipse still does not work due to gtk2 but with gtk3 it doesn't work at all. I'm using following FHS expression for that:
```nix
let
  nixpkgs = import <nixpkgs> {};
  previous = import <previous> { config = nixpkgs.config; };
  unstable = import <unstable> { config = nixpkgs.config; };
in nixpkgs.buildFHSUserEnv {
   name = "fhs";
   targetPkgs = pkgs: [];
   multiPkgs = pkgs: [
     pkgs.fontconfig
     pkgs.freetype
     pkgs.glib
     pkgs.gsettings-desktop-schemas
     pkgs.gtk2-x11
     pkgs.zulu8
     pkgs.xorg.libXi
     pkgs.xorg.libX11
     pkgs.xorg.libXtst
     pkgs.xorg.libXrender
     pkgs.xorg.libXxf86vm
     pkgs.zlib
     unstable.pkgs.webkitgtk
   ];
   runScript = "bash";
}
```
this should be more or less trasferrable to a package. I'll try to prepare this during the weekend. Code review process will hopefully help to polish the setup.
