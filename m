From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Fix build issue when inside VM and CPU is undetected
Date: Fri, 09 Dec 2016 14:14:11 +0000
Message-ID: <21016.c266023131@nixpkgs.nixlore.dev>
In-Reply-To: <21016@nixpkgs.nixlore.dev>
References: <21016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21016#issuecomment-266023131
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to hold on this for the moment until there is more information from upstream. You're right: there should be no need to set `TARGET` if we're using `DYNAMIC_ARCH`. However, if we're going to set `TARGET`, it needs to be something much older than `nehalem`. I suspect the build system is using `TARGET` to detect architecture (`DYNAMIC_ARCH` should really be called `DYNAMIC_MICROARCH`). If that's the case, there will be no harm in setting `TARGET` to some older x86-64 variant.
