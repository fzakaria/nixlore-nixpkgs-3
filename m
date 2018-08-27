From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview-5.4.1 OpenGL version problem
Date: Mon, 27 Aug 2018 10:07:34 +0000
Message-ID: <42812.c416179583@nixpkgs.nixlore.dev>
In-Reply-To: <42812@nixpkgs.nixlore.dev>
References: <42812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42812#issuecomment-416179583
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue on `nixos-18.09pre149415.8395f9aa85e` (latest `nixos-unstable` version as of a day ago). When running `glxinfo` it shows that it only supports OpenGL version 2.1, which is strange and might explain why programs won't launch:
```
$ glxinfo | grep OpenGL
OpenGL vendor string: X.Org
OpenGL renderer string: AMD Radeon (TM) RX 480 Graphics (POLARIS10, DRM 3.26.0, 4.18.1, LLVM 6.0.1)
OpenGL version string: 2.1 Mesa 18.1.5
OpenGL shading language version string: 1.40
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 2.0 Mesa 18.1.5
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 1.0.16
OpenGL ES profile extensions:
```

This issue did not occur on `nixos-18.09pre147850.2428f5dda13` (a few weeks old).
