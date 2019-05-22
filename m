From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drop LD_LIBRARY_PATH for opengl programs
Date: Wed, 22 May 2019 19:09:34 +0000
Message-ID: <11434.c494928821@nixpkgs.nixlore.dev>
In-Reply-To: <11434@nixpkgs.nixlore.dev>
References: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-494928821
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two drivers that still rely on `LD_LIBRARY_PATH` to override default system libraries, `amdgpu-pro` and `ati_drivers_x11`. Not only do they directly provide libraries like `libGL`, `libEGL`, `libGLESv2` and `libOpenCL` instead of using dispatch libraries (`libglvnd`, `opencl-icd`), they override other system libraries:
- `ati_drivers_x11` has symlinks to NixOS builds of a whole bunch of Xorg libraries (e.g. `libSM`, `libX11`, `libXext`). There is a comment in the package saying it makes some programs work, without explaining why.
- `amdgpu_pro` has replacements of `libdrm`, `libgbm`, `libkms` and some LLVM libraries (`libLTO`, `libLLVM-5.0`).

Because NixOS has patched glibc to give `LD_LIBRARY_PATH` priority over `RUNPATH`, any program that links to one of these libraries will load the one from the AMD drivers. This can result in horrible breakage (what happens to programs that link to LLVM when they get the AMD thing?).

This is so ugly and prone to break things that I think we should consider dropping both drivers. If not then we should at least go forward with dropping `LD_LIBRARY_PATH` only for drivers that don't need it (mesa, nvidia).
