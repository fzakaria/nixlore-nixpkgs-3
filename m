From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Mon, 01 Apr 2019 01:12:42 +0000
Message-ID: <51733.c478404535@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-478404535
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it. The NVIDIA docker on NixOS puts `libcuda.so` into `/usr/lib64`.

When I used bash to enter into my container, the only place that had libraries was `/usr/lib64` there was no other things like `/usr/lib/x86_64-linux-gnu`, there was not `/usr/lib` and there was no `/run` either. I think at minimum the NVIDIA docker container only produces the `/usr/lib64`. I wonder how your container has `/run/opengl-driver...` and `/usr/lib/x86_64-linux-gnu`. Note that my container image is built from `dockerTools.buildImage` which builds a container from scratch, not from an OS distro.
