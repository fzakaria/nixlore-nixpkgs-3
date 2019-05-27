From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 27 May 2019 21:25:20 +0000
Message-ID: <9415.c496308271@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-496308271
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edahlgren just wondering about the indirect thing as have recently spent a lot of time on OpenGL issues for our system (Compute Canada). Are you using X11 forwarding? I ask as I understand it tries to load `libglx_$vendor` where `$vendor` is the value reported in the [GLX_EXT_libglvnd](https://www.khronos.org/registry/OpenGL/extensions/EXT/GLX_EXT_libglvnd.txt) extension.

In our testing we noticed that enabling the indirect rendering (client sending the GL calls to the X11 sever for rendering) was something required by users using the Mac X11 server (and I expect Windows MobaXterm user as well) because it didn't support the X11 visuals required for the mesa client to perform client side software rendering (simulate GL by rendering them in software to a 2D X11 visual).

This was evident by the client program (glxinfo, glxgears, etc.) printing out a message about unsupported visuals when running over X11 forwarding from a non-linux machine. All the linux hosts we connected from did not have this issue and did not report this message. I'm presuming recent X11 servers offer the visuals required for mesa to do it client side software rendering.

I mention this as I understand indirect rendering can involve a lot of round trips between the client and the X11 server depending on the application, which can really kill performance over higher latency connections.

The best solution we found for situations where you just need to handle X11 connections was to use a mesa compiled with glx=gallium-xlib. This gives pure client-side software rendering. It is not without its own pain though as it severely restricts what other options you can turn on when building mesa (e.g., no EGL support, no libvglvnd support, etc.).

Still doing some work on this (currently sidetracked no other duties), but here is the basic derivation so far

```
mesa_glxgallium = stdenv.mkDerivation rec {
  version = super.mesa_noglu.version;
  name = "mesa-glxgallium-${version}";
  src = super.mesa_noglu.src;

  outputs = [ "out" "dev" ];

  configureFlags = [
    "--with-gallium-drivers=swrast"
    "--with-platforms=x11"           # surfaceless would make sense, but egl requires dri
    "--disable-dri"
    "--enable-glx=gallium-xlib"      # gallium-xlib requires no dri
    "--enable-gallium-osmesa"
    "--enable-llvm"
    "--disable-egl"                  # egl requries dri for some reason
    "--disable-gbm"                  # gbm requires dri for some reason
    "--enable-llvm-shared-libs"
    "--disable-opencl"
  ];
  nativeBuildInputs = [
    autoreconfHook pkgconfig
    python2
  ];
  propagatedBuildInputs = [ ];
  buildInputs = [
    llvmPackages.llvm
    xorg.xorgproto xorg.libX11 xorg.libXext xorg.libxcb
    expat
  ];

  enableParallelBuilding = true;

  meta = with stdenv.lib; {
    description = "An open source implementation of OpenGL";
    homepage = https://www.mesa3d.org/;
    license = licenses.mit; # X11 variant, in most files
    platforms = platforms.linux;
  };
};
```
