From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos opengl: add s2tc to mesa drivers by default
Date: Mon, 14 Apr 2014 06:11:23 +0000
Message-ID: <2200.c40335757@nixpkgs.nixlore.dev>
In-Reply-To: <2200@nixpkgs.nixlore.dev>
References: <2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2200#issuecomment-40335757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange, something wrong with the packaging. I _am_ keeping switch to s3tc instead as an option in this PR.

Maybe I would do #2242 as well by symlinking `mesa_noglu.out` (libGL etc.), `mesa_noglu.drivers` and the chosen texture compression lib, all together. I would first find why this PR doesn't work (I try to avoid LD_LIBRARY_PATH blowup, moreover `nixos-rebuild switch` changes symlinks immediately, but not environment).

Did you look if s2tc got into `/run/opengl-drivers{,-32}`?
