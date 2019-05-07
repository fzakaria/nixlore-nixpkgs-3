From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 07 May 2019 18:40:15 +0000
Message-ID: <60985.c490207045@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-490207045
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added patching of some CUDA things.

With these patches, I have then removed that `LD_LIBRARY_PATH` settings from `opengl.nix` and do not see any breakage. KDE Plasma, Chromium, Blender, and Steam+games still work fine on my system with NVIDIA driver.

I suggest we apply the changes in this PR and also remove that `LD_LIBRARY_PATH`, then we can fix any breakages that people report by patching `RUNPATH` the same way. I would be really great to get rid of that `LD_LIBRARY_PATH` (it's a hack and it slows down program startup).
