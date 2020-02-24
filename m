From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Mon, 24 Feb 2020 14:51:25 +0000
Message-ID: <80075.c590358651@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-590358651
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Thanks for the help! you were right! `go build` needs the header files that are on the dev derivation of the libs.
I added all the libs required but it fails with a `segmentation fault` :(
But if I use an empty `nix-shell`, it works!
I just to understand why this error outside the shell :thinking: 

*Error*
![image](https://user-images.githubusercontent.com/7820865/75161734-0e01cb00-56fb-11ea-9f62-0ca184e8723f.png)

*On a nix shell*
![image](https://user-images.githubusercontent.com/7820865/75162145-cfb8db80-56fb-11ea-906f-029b3ceff5fa.png)

*Current code*
```nix
{ buildGoModule, buildFHSUserEnv, pkgconfig, fetchFromGitHub,
  stdenv, libXxf86vm, writeScript, xorg, libglvnd}:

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
  };

in buildFHSUserEnv rec {
  name = pname;
  targetPkgs = pkgs: [
    hover
  ] ++ libs;

  runScript = "hover";
}
```
