From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: drop intel from videoDrivers
Date: Mon, 17 Jun 2019 13:45:07 +0000
Message-ID: <55583.c502688323@nixpkgs.nixlore.dev>
In-Reply-To: <55583@nixpkgs.nixlore.dev>
References: <55583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55583#issuecomment-502688323
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'm not sure that there _is_ any relationship between the (Intel) display and OCL drivers - I didn't see any mention of a GPU driver requirement on Intel's website, nor in the READMEs in their github repos.

I tested disabling modesetting and using the fbdev and vesa drivers on my machine, in turn, and `waifu2x-converter-cpp --force-OpenCL` still ran fine with both, even though the vesa driver doesn't actually work for me. This is using `intel-ocl` though, since I'm on CL-R.

@volth could you test the same with `beignet`?
