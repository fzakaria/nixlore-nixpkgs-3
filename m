From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Wed, 22 May 2019 07:28:18 +0000
Message-ID: <60985.c494686655@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-494686655
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this I got hit by SDDM breakage in nixos-unstable (not caused by this, happens also on vanilla nixos-unstable, #61840). So I used LightDM instead, but with LightDM one still gets something in `LD_LIBRARY_PATH` (see [comment here](https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-494673920)).

I will try removing that xserver `LD_LIBRARY_PATH` and fixing resulting breakage, but cannot do it for all drivers. But I don't think we should delay merging this (minus the `LD_LIBRARY_PATH` removal which can be done layer once more testing was done without it).
