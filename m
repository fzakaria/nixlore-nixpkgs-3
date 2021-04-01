From: "ln42" <ln42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: add mono build
Date: Thu, 01 Apr 2021 20:44:01 +0000
Message-ID: <42160.c812161480@nixpkgs.nixlore.dev>
In-Reply-To: <42160@nixpkgs.nixlore.dev>
References: <42160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42160#issuecomment-812161480
X-GitHub-Login: ln42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just sharing an humble overlay (`~/.config/nixpkgs/overlays/godot-mono/default.nix`) based on @ThibaultLemaire env:
```
self: super: {
  godot-mono = with super;
  let
    arch = "64";
    version = "3.2.3";
    pkg = stdenv.mkDerivation  {
      name = "godot-mono-unwrapped";
      buildInputs = [ unzip ];
      unpackPhase = "unzip $src";
      version = version;
      src = fetchurl {
        url = "https://downloads.tuxfamily.org/godotengine/${version}/mono/Godot_v${version}-stable_mono_x11_${arch}.zip";
        sha256 = "4ad458402da2870203ea5db1653f41e927236fe95465bc4d39ae5bff29e32154";
      };
      installPhase = ''
        cp -r . $out
      '';
    };
  in buildFHSUserEnv {
    name = "godot-mono";
    targetPkgs = pkgs: (with pkgs;
      [ libpulseaudio
        xorg.libX11
        xorg.libXcursor
        xorg.libXinerama
        xorg.libXrandr
        xorg.libXrender
        xorg.libXi
        alsaLib
        libGL
        msbuild
      ]);
    runScript = "${pkg.outPath}/Godot_v${version}-stable_mono_x11_${arch}/Godot_v${version}-stable_mono_x11.${arch}";
  };
}
```
