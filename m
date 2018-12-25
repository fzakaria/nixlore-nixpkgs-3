From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Tue, 25 Dec 2018 17:11:59 +0000
Message-ID: <46032.c449863701@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-449863701
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that as of CUDA 10 the situation has changed somewhat: https://docs.nvidia.com/deploy/cuda-compatibility/index.html

Previously, the host `nvidia.ko` driver and the coupled `libcuda.so.1` driver had to be equivalent -- they were tightly woven and must come from the same driver package, as there were no compatibility guarantees. But with CUDA 10, there is a measure of compatibility between newer `libcuda.so.1` versions -- in other words, you can deploy a new `libcuda.so.1` with an older CUDA 10 `nvidia.ko`

The push for this is likely part of Nvidia's GPU containerization push -- people want to use arbitrary containers with arbitrary CUDA userspace libraries, but there can only be a single host kernel offering GPU resources (with a particular `nvidia.ko`), which the container cannot control.

I believe this should ease the requirements for Nix style builds, because now we can simply pick a random `linuxPackages.nvidia_x11` package and use the accompanying `libcuda.so.1` in order to provide a runtime driver. In fact with CUDA 10, we could in theory remove `libcuda.so` from `linuxPackages` itself since the underlying driver package is less important. (We could offer a separate expression for the userspace CUDA driver component, for instance.)

I currently have something like this working: a full PyTorch 1.0 training application that can run inside of a container using the coupled `libcuda.so.1` driver from `linuxPackages.nvidia_x11` -- In fact I am running this on machines with *different* kernels entirely from the `nvidia_x11` package; my host machine is `linuxPackages_4_19`, but it does have `nvidia.ko` installed of course, and the container hardcodes `LD_PRELOAD` to `lib/libcuda.so.1` in the `linuxPackages.nvidia_x11` package.

This works fine, although I haven't quite gotten GPU acceleration working inside a container yet, but the libraries all work fine -- I think it's pretty close, though. (I need to set up a machine with the Nvidia Container Runtime so I can actually debug it, but I'm not enthused about supporting that in NixOS...)

In a nutshell: I think this means it may be possible to avoid the usage of `/run/opengl-driver/` in the rpath, etc, at least for limited-compatibility cases(or at least reliably work around it, as I have), in the long run.
