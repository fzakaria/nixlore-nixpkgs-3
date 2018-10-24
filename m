From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Wed, 24 Oct 2018 06:12:22 +0000
Message-ID: <17162.c432525890@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-432525890
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After spending some time trying to fix it myself I think the best approach is to use nix-shell rather than doing proper packaging. The furthest I got is the following shell.nix:
```
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";

  # UE4_LINUX_USE_LIBCXX = "0";
  UE_USE_SYSTEM_MONO = "1";
  # SDL_VIDEO_X11_VISUALID = "";

  common = [
    libdrm
    libGL libGL_driver mesa_noglu

    xorg.libX11
    xorg.libXau
    xorg.libxcb
    xorg.libXcursor
    xorg.libXext
    xorg.libXfixes
    xorg.libXi
    xorg.libXinerama
    xorg.libXrandr
    xorg.libXrender
    xorg.libXScrnSaver
    xorg.libXxf86vm
    xorg.xextproto
    xorg.xineramaproto
  ];

  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath([
    stdenv.cc.cc.lib
  ] ++ common);

  buildInputs = ([
    libtool
    xdg-user-dirs
    bashInteractive
    pkgconfig
    clang mono which

    SDL2.dev
  ] ++ common);
}
```
On my laptop I can build the engine in that shell, it displays loading screen, and then exits with a message that it can't initialize opengl 4 window. It could be that it's purely because my laptop's intel gpu is not good enough for UE4. `SDL_VIDEO_X11_VISUALID=0x020 ./Engine/Binaries/Linux/UE4Editor -opengl3` didn't solve the problem as it were trying to initialize opengl 3.3 or something, and max supported version for my gpu was 3.2 if I figured it out correctly.
