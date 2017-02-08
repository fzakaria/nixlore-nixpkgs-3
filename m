From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 05:44:07 +0000
Message-ID: <22241.c278234970@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278234970
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mystery solved! I had to use a jumper to disable the onboard VGA in order to get the AMD graphics card working. @corngood thanks a lot for the help, and for being patient with me here!

On the other hand, OpenCL doesn't work. ~~Somehow there is a default `/run/opengl-driver/lib/libOpenCL.so.1`, which (I presume is from Mesa?) doesn't work.~~ I also tried the `libOpenCL.so.1` from amdgpu-pro, as well as the one from AMDAPP-SDK 3.0 downloaded from AMD site. I get the same `-1001` returned from `clGetPlatformIDs` call when I run any OpenCL test program. Oh well, guess there is more homework for me to do.
