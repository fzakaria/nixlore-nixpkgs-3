From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Mon, 17 Feb 2020 12:41:35 +0000
Message-ID: <80075.c586975931@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-586975931
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @jonringer, I tried to build without docker, but I always stuck in the same... when run hover, It tries to compile `go-flutter`, which needs `libGL` and other libs, I already tried to wrap, but it looks like doesn't work :/

Trying to wrap `pkgconfig` with libs:
```nix
  postInstall = ''
    mkdir -p $out/share
    cp -r assets $out/share/assets
    chmod -R a+rx $out/share/assets

    wrapProgram "$out/bin/hover" \
      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ glfw libX11 libXcursor libXinerama libXrandr libXxf86vm libXi libGL]} \
      --prefix PATH : ${pkgconfig}/bin \
      --prefix PKG_CONFIG_PATH : ${glfw}/lib \
      --prefix PKG_CONFIG_PATH : ${libGL}/lib
  '';

Error when `hover run`:
```
![image](https://user-images.githubusercontent.com/7820865/74654453-12613d80-5169-11ea-96b1-472b89040361.png)

That's why I tried with docker and worked, but if you have any idea, please help me :sweat_smile:
