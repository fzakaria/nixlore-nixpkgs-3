From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Fri, 05 Apr 2019 21:03:21 +0000
Message-ID: <33619.c480421389@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-480421389
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  I  think it is honestly better to just drop `amdgpu-pro` support.  The open source amd drivers are co-maintained by AMD and are well-supported.

Afaik the only difference between the `-pro` driver and the upstream `amdgpu` drm + `mesa` is that it uses a propietory shader compiler.  Given that   AMD is actively working on using `LLVM` for that instead  in their https://github.com/GPUOpen-Drivers/AMDVLK and  https://github.com/RadeonOpenCompute/ROCm projects,it seems like `-pro` seems to have less and less benefits.

I've been planning to package https://github.com/RadeonOpenCompute/ROCm for a while now, such that we can use `OpenCL` on AMD cards.  That would solve the final `-pro` usecase.  I could open a new issue for that to track that.


On the other hand; it doesn't hurt to keep the package in nixpkgs, as long as we document somewhere that it's only supported for the LTS kernels which AMD advertises.
