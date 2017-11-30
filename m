From: "yellowgh0st" <yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.14 breakage tracking issue
Date: Thu, 30 Nov 2017 01:05:42 +0000
Message-ID: <31640.c348049450@nixpkgs.nixlore.dev>
In-Reply-To: <31640@nixpkgs.nixlore.dev>
References: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640#issuecomment-348049450
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have tested patch for linux 4.13 from this thread:

https://devtalk.nvidia.com/default/topic/1025051/fully-working-patches-2-of-them-for-nvidia-driver-340-104-compiler-installer-file-and-linux-kernels-4-13-amp-4-14/?offset=5

which works great without any other stuff.

The patch from the same thread for 4.14 fixes **kernel/uvm/nvidia_uvm_lite.c** and  **kernel/nv-drm.c**
however the one you pushed in 6aa3f54 patches only the second file.

We probably need the one provided in this thread.

I could test it when 4.14 will be available in unstable.

btw.

I could successfully build NVIDIA-Linux-x86_64-**340.104** on linux 4.13

Patched with:
https://gist.githubusercontent.com/anonymous/46c78d06d9444c6ea574a1c77def3e42/raw/de58e60175cde2ca920efa56f71198f03987d1a5/nv_patch_340.104_linux_kernel_4.13

From: https://devtalk.nvidia.com/default/topic/1025051/fully-working-patches-2-of-them-for-nvidia-driver-340-104-compiler-installer-file-and-linux-kernels-4-13-amp-4-14/

$ uname -a
Linux nixOs 4.13.16 #1-NixOS SMP Fri Nov 24 07:35:59 UTC 2017 x86_64 GNU/Linux
$ nixos-version 
17.09.git.7f6f0c4 (Hummingbird)
