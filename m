From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 28 May 2019 04:42:28 +0000
Message-ID: <9415.c496362771@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-496362771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twhitehead If you mean X11 forwarding in the sense of ssh -X, no. I'm just enabling +iglx on a local X server. In my setup, local X clients link to libGLX_indirect.so which happens to symlink to libGLX_mesa.so. These local X clients use libGLX_mesa.so to send GL requests to the X server using IPC (kernel pipe or shared memory). The X server links to host GL libs (e.g. nvidia). Doing things this way is a bit absurd given that it's all local, but the indirection acts as a boundary between nix applications and the system. In this setup, there isn't a high latency connection because there's no remote machine.

Regarding needing indirect rendering for pure software rendering to work on macOS --- that's good to know! I sent [this email](https://lists.freedesktop.org/archives/mesa-users/2019-May/001533.html) 2 days ago to the mesa users mailing list. It asks about building gallium on/for macOS and whether there's support for gallium on macOS without X, [like how they support GDI for Windows](https://www.mesa3d.org/llvmpipe.html). My goal here is to offer software rendering as a basic working option for nix users if configuring an X server or graphics drivers is too cumbersome. I'm trying to get hold of cheap, used macOS laptops or servers to test.

As for libglvnd, [I ran into that too](https://discourse.nixos.org/t/software-rendering-using-mesa-not-possible/3023) :frowning_face: On Linux at least, libglvnd seems to ask the X server which libGXL_vendor.so to load, like you say. So if you're like me and have nvidia drivers installed on your system, libglvnd will blindly try to use them, even if you want to use pure software rendering instead. To get around this, I built a gallium libGL.so from scratch and linked simple nix GUIs (e.g. qt apps, editors) to that. Here's my derivation, which looks similar to yours:

```
{ stdenv, fetchurl, pkgconfig
, scons, flex_2_5_35, bison2
, python27, python27Packages
, llvm_35, xorg, expat
}:

stdenv.mkDerivation rec {
  name    = "swr-${version}";
  version = "19.0.5";

  src = fetchurl {
    url    = "https://mesa.freedesktop.org/archive/mesa-${version}.tar.gz";
    sha256 = "0w2ff9gzahg4djmqmb903gm9bqqcs1x8piw7g0g5vhdy4f6bgrmn";
  };

  nativeBuildInputs = [
    pkgconfig scons flex_2_5_35 bison2
    python27 python27Packages.Mako
  ];

  buildInputs = [
    llvm_35 xorg.libX11 xorg.libXext
    xorg.libXdamage xorg.libXfixes expat
  ];

  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
  
  buildPhase = ''
    scons build=release libgl-xlib
  '';

  installPhase = ''
    mkdir -p $out/lib
    cp build/linux-x86_64/gallium/targets/libgl-xlib/* $out/lib/
  '';
}
```

You use it like this (substitute qtcreator and qt5Full packages with your GUI app):

```
$ nix-shell -p swr qtcreator qt5Full
[nix-shell:~]$ export LD_LIBRARY_PATH=/nix/store/xhzgpc7rgj760vfxk5qad6iqaaw519qg-swr-19.0.5/lib
[nix-shell:~]$ qtcreator
```

I would have taken your approach (super.mesa_noglu) but I wanted to try building the recommended way with scons. [See the gallium project page for more details](https://www.mesa3d.org/llvmpipe.html). The derivation could probably be much improved by people with more experience than me.

Regarding this severely restricting other options you can build with (e.g. EGL, libvglvnd) maybe that's OK. One can have multiple libGL.so libraries in one's nix store for different needs. Some package could try to bridge them all together into the "one true libGL.so", but I find it important to have the option to just use one separately in a simple way (like software rendering only). As for libglvnd, my understanding after reading [this thread](https://bbs.archlinux.org/viewtopic.php?id=244003) is that it's more for handling optimus setups (e.g. intel + nvidia) than being a generic dispatching library (see comment 8). Perhaps someone can correct or validate that.

----

@guibou Cool, right. I guess I'm curious, is there still a chance that the drivers nixGL installs can somehow link poorly with applications pinned to specific versions of libstdc++, etc? I guess that'd be true if the drivers can't be compiled from source using the same standard libs and compiler as the application?

----

@vcunat Got it, thanks :smile: My goal here is to make it very easy for the academics I work with to use and build nix GUI apps so they can make their research results (which sometimes depend on GUIs) more reproducible and friendly to people creating derivative work. They rarely have the patience or knowledge to debug their development system like we're doing in this thread. They might eventually become NixOS users, but not at the beginning.

----

I've been thinking more about the problem in this thread in general, curious to hear more thoughts. It seems that nix, AppImage, docker, chroot, and all other things that try to statically define or contain applications suffer from the same problem. That there are systems libraries you _link_ to (e.g. libGL.so) that you can't statically link to _ahead of time_ because they depend on variable hardware. 

Like others have said, in many cases the ABIs of these libraries and their dependencies are stable. But the set of possible libGL.so dependencies (e.g. libc, libz, libxcb, libstdc++) isn't well specified or stable as far as I know. So application developers seem to build with old versions of their compiler and pray. That seems somewhat contrary to nix: with nix, you're encouraged to be very specific about versions of libraries so your app or experiment is reproducible for others (a great thing). And in practice, libGL.so (and other systems libs) can make that impossible or fragile at best.

Instead, I think what I want is libGL.so and all other systems libraries I don't know about (but need in the same way I need the Linux kernel) to be built into a separate process that uses IPC to communicate with dependent apps (shared memory for IPC, ideally). That means there's no linking conflicts between system libs and apps. And if the ABI of libGL is stable, in this model that's the only ABI I need to care about. Indirect rendering through an X server is one way to do this. But it could probably be a lot simpler than that. The only problem is that I don't know how to achieve it yet.
