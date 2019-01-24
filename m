From: "madjam002" <madjam002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Thu, 24 Jan 2019 23:20:18 +0000
Message-ID: <49402.c457395675@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-457395675
X-GitHub-Login: madjam002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as an FYI, I tried LLVM 7 with Mesa on NixOS Unstable and I get the following errors when trying games from Steam Proton (might be unrelated):

```
[  551.019500] amdgpu 0000:01:00.0: GPU fault detected: 147 0x09d84401 for process Overcooked.exe pid 5241 thread Overcooked.exe pid 5241
[  551.019504] amdgpu 0000:01:00.0:   VM_CONTEXT1_PROTECTION_FAULT_ADDR   0x0D70013B
[  551.019505] amdgpu 0000:01:00.0:   VM_CONTEXT1_PROTECTION_FAULT_STATUS 0x08044001
[  551.019507] amdgpu 0000:01:00.0: VM fault (0x01, vmid 4, pasid 32774) at page 225444155, read from 'TC5' (0x54433500) (68)
[  562.390204] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx timeout, signaled seq=55183, emitted seq=55186
```

I'm trying LLVM 7 by using the following (this also could be completely wrong, I'm new to NixOS!):
```
packageOverrides = pkgs: with pkgs.stdenv.lib;
      let
        mesa = ((pkgs.mesa_noglu.override {
          llvmPackages = pkgs.llvmPackages_7;
        }));
      in {
        mesa_drivers = mesa.drivers;
      };
```

```
$ DISPLAY=:0 glxinfo | grep "OpenGL"
OpenGL vendor string: X.Org
OpenGL renderer string: AMD Radeon (TM) RX 480 Graphics (POLARIS10, DRM 3.27.0, 4.20.3, LLVM 7.0.1)
OpenGL core profile version string: 4.5 (Core Profile) Mesa 18.3.1
OpenGL core profile shading language version string: 4.50
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 4.5 (Compatibility Profile) Mesa 18.3.1
OpenGL shading language version string: 4.50
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.2 Mesa 18.3.1
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
OpenGL ES profile extensions:
```

LLVM 6 works fine.
