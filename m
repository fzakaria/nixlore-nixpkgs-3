From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 23 Feb 2020 18:15:12 +0000
Message-ID: <80075.c590098976@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-590098976
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I realized that was my fault, forget it about [this error](https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-587240355).
Now I'm stuck again, but using `buildFHSUserEnv` and not using `docker`.

The derivation builds successfully but fails at runtime when running `hover run` because hover [tries to run a `go build`](https://github.com/go-flutter-desktop/hover/blob/master/cmd/build.go#L606-L634) when user runs `hover run`.
So when I `hover run`, it fails because `go` can't find `libGL` dependencies. It seems that the env built by `buildFHSUserEnv` is ignoring the dependencies from `hover` derivation.
Am I missing something?

Error
![image](https://user-images.githubusercontent.com/7820865/75117287-e81eec80-564e-11ea-919b-d3529aa5f3da.png)

Derivation
```nix
{ buildGoModule, buildFHSUserEnv, pkgconfig, makeWrapper, fetchFromGitHub,
  libGL, glfw, stdenv, libX11, libXcursor, libXi, libXinerama, libXrandr,
  libXxf86vm}:
let
  pname = "hover";
  version = "unstable-2020-01-23";

  meta = with stdenv.lib; {
    description = "A build tool to run Flutter applications on desktop";
    homepage = "https://github.com/go-flutter-desktop/hover";
    license = licenses.bsd3;
    maintainers = [ maintainers.ericdallo ];
    platforms = platforms.linux ++ platforms.darwin;
  };

  fullPath = stdenv.lib.makeLibraryPath [
    glfw
    libGL
    libX11
    libXcursor
    libXi
    libXinerama
    libXrandr
    libXxf86vm
  ];

  hover = buildGoModule rec {
    inherit pname version meta;

    subPackages = [ "." ];

    modSha256 = "019lg3s86965jyqfy83hb52y5rb6g91prsg3ckjxbcnca68lsdja";

    src = fetchFromGitHub {
      rev = "a6f11fe3c4946c9e7cce75360902bd79a077ccf4";
      owner = "go-flutter-desktop";
      repo = pname;
      sha256 = "0pwdzd34zcbyspl7qiwfcrppr6zxp2zliqg9n8s6s3l6k7mffl9j";
    };

    buildInputs = [ makeWrapper pkgconfig ];

    patches = [
      ./fix-assets-path.patch
    ];

    postInstall = ''
      mkdir -p $out/share
      cp -r assets $out/share/assets
      chmod -R a+rx $out/share/assets

       wrapProgram $out/bin/hover \
        --prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib/hover
    '';
  };

in  buildFHSUserEnv {
  name = "${pname}";
  targetPkgs = pkgs: [
    hover
  ];
  
  runScript = "hover";
```
