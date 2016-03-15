From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver 361.28 makes programs crash
Date: Tue, 15 Mar 2016 22:39:56 +0000
Message-ID: <13942.c197055731@nixpkgs.nixlore.dev>
In-Reply-To: <13942@nixpkgs.nixlore.dev>
References: <13942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13942#issuecomment-197055731
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The GLVND libraries do work, but you must create version symlinks to specific libraries.  The libraries being `libGLX_nvidia.so.0`, `libEGL_nvidia.so.0`, `libGLESv1_CM_nvidia.so.1`, `libGLESv2_nvidia.so.2`, & `libGL.so.1`.
> 
> https://devtalk.nvidia.com/default/topic/915640/unix-graphics-announcements-and-news/multiple-glx-client-libraries-in-the-nvidia-linux-driver-installer-package/
> 
> Fixing this will resolve the random segfaults you are encountering when libEGL looks for the library named with a specific version that doesn't exist at runtime.
> 
> https://github.com/triton/triton/blob/master/pkgs/all-pkgs/nvidia-drivers/builder-generic.sh

Part of:
https://github.com/NixOS/nixpkgs/pull/12719
