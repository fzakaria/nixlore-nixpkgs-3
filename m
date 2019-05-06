From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Mon, 06 May 2019 17:07:27 +0000
Message-ID: <60985.c489696809@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-489696809
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot about VDPAU though, where we have `libvdpau` as the dispatch library. From what I can tell, it does not need `LD_LIBRARY_PATH`, because we configure it with `--with-module-dir=${libGL_driver.driverLink}/lib/vdpau` and the code tries to `dlopen` `<module_dir>/lib/vdpau/libvdpau_<vendor>.sh`. So it should keep working if we get rid of `LD_LIBRARY_PATH`.

I will remove that `LD_LIBRARY_PATH` on my system and see if things break.
