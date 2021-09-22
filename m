From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing CUDA .pc files
Date: Wed, 22 Sep 2021 22:26:38 +0000
Message-ID: <54395.c925373863@nixpkgs.nixlore.dev>
In-Reply-To: <54395@nixpkgs.nixlore.dev>
References: <54395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54395#issuecomment-925373863
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like these .pc files are only introduced by downstream packagers, like Arch (https://aur.archlinux.org/cgit/aur.git/tree/cuda.pc?h=cuda-11.1) and Debian (https://salsa.debian.org/nvidia-team/nvidia-cuda-toolkit/-/blob/master/debian/cuda.pc.in). If that's enough to consider them a de facto standard, we can certainly do the same. However, I'd also say that gstreamer should be more distro-agnostic here.

Note that libcuda.so should be linked using the toolkit _stub_ at compile-time, and rpath-patched using addOpenGLRunpath so it picks up the correct cuda driver from the running system. So I think the correct libdir for cuda.pc would be more like `${cudatoolkit}/lib/stubs`
