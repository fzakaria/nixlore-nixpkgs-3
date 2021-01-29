From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Fri, 29 Jan 2021 12:39:23 +0000
Message-ID: <80936.c769781664@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-769781664
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has started failing for me again after updating my 20.09 channel. Any ideas?

```
kitty
[029 12:35:41.007051] [glfw error 65542]: GLX: No GLXFBConfigs returned
[029 12:35:41.007061] [glfw error 65545]: GLX: Failed to find a suitable GLXFBConfig
[029 12:35:41.007067] Failed to create GLFW temp window! This usually happens because of old/broken OpenGL drivers. kitty requires working OpenGL 3.3 drivers
```

```
nix run nixpkgs.glxinfo -c glxinfo | grep OpenGL
OpenGL vendor string: NVIDIA Corporation
OpenGL renderer string: GeForce RTX 3080/PCIe/SSE2
OpenGL core profile version string: 4.6.0 NVIDIA 455.38
OpenGL core profile shading language version string: 4.60 NVIDIA
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 4.6.0 NVIDIA 455.38
OpenGL shading language version string: 4.60 NVIDIA
OpenGL context flags: (none)
OpenGL profile mask: (none)
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.2 NVIDIA 455.38
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
OpenGL ES profile extensions:
```
