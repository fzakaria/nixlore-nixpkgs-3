From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Tue, 18 Feb 2020 02:13:28 +0000
Message-ID: <80075.c587240355@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-587240355
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I'm trying to use `buildFHSUserEnv`, but it looks like that when run the generated binary(`hover run`), it does not find `flutter` that is on my $PATH. Before `buildFHSUserEnv` this was working, Do I need to add something more?

Currently Im using `flutter` in a non nix way exporting on my `bash_profile` while there's no stable derivation. Can this problem be related to this?
```bash
export PATH="$PATH:$HOME/flutter/bin"
```

Source with `buildFHSUserEnv`:
```nix
{ buildGoModule, buildFHSUserEnv, docker, fetchFromGitHub, glfw, libGL, libX11, libXcursor, libXi,
  libXinerama, libXrandr, libXxf86vm, makeWrapper, stdenv}:
let
  package =  buildGoModule rec {
    pname = "hover";
    version = "unstable-2020-01-23";
    subPackages = [ "." ];

    modSha256 = "019lg3s86965jyqfy83hb52y5rb6g91prsg3ckjxbcnca68lsdja";

    src = fetchFromGitHub {
      rev = "a6f11fe3c4946c9e7cce75360902bd79a077ccf4";
      owner = "go-flutter-desktop";
      repo = pname;
      sha256 = "0pwdzd34zcbyspl7qiwfcrppr6zxp2zliqg9n8s6s3l6k7mffl9j";
    };

    nativeBuildInputs = [ makeWrapper ];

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

    meta = with stdenv.lib; {
      description = "A build tool to run Flutter applications on desktop";
      homepage = "https://github.com/go-flutter-desktop/hover";
      license = licenses.bsd3;
      maintainers = [ maintainers.ericdallo ];
      platforms = platforms.linux ++ platforms.darwin;
    };
  };
in buildFHSUserEnv {
  name = package.pname;

  targetPkgs = pkgs: [
    libGL
  ];

  runScript = "hover";
}
```

Error:
```bash
hover: Failed to run flutter --version: exit status 
```
