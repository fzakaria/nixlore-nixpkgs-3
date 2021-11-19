From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Fri, 19 Nov 2021 01:56:44 +0000
Message-ID: <80936.c973656227@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-973656227
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this with `nix-env` and `nix-shell`, with `20.05` channel.

```
$ kitty
[323 01:22:47.635093] [glfw error 65542]: GLX: No GLXFBConfigs returned
[323 01:22:47.635109] [glfw error 65545]: GLX: Failed to find a suitable GLXFBConfig
[323 01:22:47.635116] Failed to create GLFW temp window! This usually happens because of old/broken OpenGL drivers. kitty requires working OpenGL 3.3 drivers.
```

However, it worked via `environment.systemPackages`, most likely because my system nixpkgs is significantly newer, pinned to a weeks old `nixos-unstable`: b67e752c29f18a0ca5534a07661366d6a2c2e649

The same contrast happened with `glxinfo`:
```
$ glxinfo
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
```
vs 
```
$ glxinfo | grep OpenGL
OpenGL vendor string: AMD
OpenGL renderer string: Radeon RX 570 Series (POLARIS10, DRM 3.42.0, 5.15.0, LLVM 12.0.1)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 21.2.5
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 4.6 (Compatibility Profile) Mesa 21.2.5
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.2 Mesa 21.2.5
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
OpenGL ES profile extensions:
```

So maybe this is fixed now?
