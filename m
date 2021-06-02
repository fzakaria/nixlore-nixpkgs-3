From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: add mono build
Date: Wed, 02 Jun 2021 13:57:30 +0000
Message-ID: <42160.c853050881@nixpkgs.nixlore.dev>
In-Reply-To: <42160@nixpkgs.nixlore.dev>
References: <42160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42160#issuecomment-853050881
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dustinlacewell Here's what I'm using to run Godot Mono 3.3.2 on nixos-unstable, based on @ln42's overlay:
```
self: super: {
  godot-mono = with super;
  let
    arch = "64";
    version = "3.3.2";
    releaseName = "stable";
    subdir = "";
    pkg = stdenv.mkDerivation  {
      name = "godot-mono-unwrapped";
      buildInputs = [ unzip ];
      unpackPhase = "unzip $src";
      version = version;
      src = fetchurl {
        url = "https://downloads.tuxfamily.org/godotengine/${version}${subdir}/mono/Godot_v${version}-${releaseName}_mono_x11_${arch}.zip";
        sha256 = "sha256-imyJ/oYjZ++EeEdN99JrUuBapMr40PSuGWcuRTEc0Qw=";
      };
      installPhase = ''
        cp -r . $out
      '';
    };
  in buildFHSUserEnv {
    name = "godot-mono";
    targetPkgs = pkgs: (with pkgs;
      [ alsaLib
        dotnetCorePackages.sdk_5_0
        libGL
        libpulseaudio
        libudev
        xorg.libX11
        xorg.libXcursor
        xorg.libXext
        xorg.libXi
        xorg.libXinerama
        xorg.libXrandr
        xorg.libXrender
        zlib
      ]);
    runScript = "${pkg.outPath}/Godot_v${version}-${releaseName}_mono_x11_${arch}/Godot_v${version}-${releaseName}_mono_x11.${arch}";
  };
}
```
Also, in Godot under 'Editor' -> 'Editor settings...' -> 'Mono' -> 'Builds', I have 'Build Tool' set to 'dotnet CLI'.
