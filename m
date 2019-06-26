From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Wed, 26 Jun 2019 22:34:25 +0000
Message-ID: <61981.c506069600@nixpkgs.nixlore.dev>
In-Reply-To: <61981@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#issuecomment-506069600
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested these drivers (`services.xserver.videoDrivers`) with master and this PR cherry-picked:
- `ati`: glxinfo, es2_info, vdpauinfo (opencl and vulkan don't work here anyway).
- `amdgpu`: glxinfo, es2_info, vdpauinfo, vulkaninfo (opencl don't work here anyway).
- `intel`: glxinfo, es2_info, vulkanifo (opencl and vdpau don't work here anyway).
Also everything works with NVidia driver (tested that earlier). I think this is ready.
