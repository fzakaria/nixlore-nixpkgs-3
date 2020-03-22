From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 22 Mar 2020 14:33:46 +0000
Message-ID: <80075.c602215368@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-602215368
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, thanks for the tip, I'm trying to use `addOpenGLRunpath` like blender, but I think I'm doing something wrong:
```nix
{ lib, buildGoModule, buildFHSUserEnv, pkgconfig, fetchFromGitHub,
  stdenv, libXxf86vm, writeScript, xorg, libglvnd, addOpenGLRunpath }:

let
  pname = "hover";
  version = "unstable-2020-01-23";

  libs = with xorg; [
    libXi
    libXxf86vm
    libglvnd.dev
    libX11.dev
    libXcursor.dev
    libXinerama.dev
    libXrandr.dev
    libXrender.dev
    xorgproto
  ];

  hover = buildGoModule rec {
    inherit pname version;

    meta = with stdenv.lib; {
      description = "A build tool to run Flutter applications on desktop";
      homepage = "https://github.com/go-flutter-desktop/hover";
      license = licenses.bsd3;
      maintainers = [ maintainers.ericdallo ];
      platforms = platforms.linux ++ platforms.darwin;
    };

    subPackages = [ "." ];

    modSha256 = "019lg3s86965jyqfy83hb52y5rb6g91prsg3ckjxbcnca68lsdja";

    src = fetchFromGitHub {
      rev = "a6f11fe3c4946c9e7cce75360902bd79a077ccf4";
      owner = "go-flutter-desktop";
      repo = pname;
      sha256 = "0pwdzd34zcbyspl7qiwfcrppr6zxp2zliqg9n8s6s3l6k7mffl9j";
    };

    nativeBuildInputs = [ addOpenGLRunpath ];

    buildInputs = [ pkgconfig ] ++ libs;

    patches = [
      ./fix-assets-path.patch
    ];

    postPatch = ''
      sed -i 's|@assetsFolder@|'"''${out}/share/assets"'|g' internal/fileutils/assets.go
    '';

    postInstall = ''
      mkdir -p $out/share
      cp -r assets $out/share/assets
      chmod -R a+rx $out/share/assets
    '';

    postFixup = ''
      addOpenGLRunpath $out/bin/hover
    '';
  };

in buildFHSUserEnv rec {
  name = pname;
  targetPkgs = pkgs: [
    hover
  ] ++ libs;

  runScript = "hover";
}
```

Output:
![image](https://user-images.githubusercontent.com/7820865/77252114-f867be80-6c30-11ea-91f8-c6010ce2e9b6.png)
