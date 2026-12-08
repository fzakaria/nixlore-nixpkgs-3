From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 04:56:08 +0000
Message-ID: <598757.c7506448151@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7506448151
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208045608.a9snwpWP1HxZPoDeKe2CvJqQTfDOJT7ZXABTzGly2pg@z>

You may be able to speed up with some extra shepherding. 
- `composable_kernel` `aotrition` are CPU bounds an perform particularly poorly if building in parallel with any other package. 
  - `composable_kernel` is an early dep with low dependencies making building it specifically at the start tractable
  - `aotrition` can be built first/last as it only needs the `clr` and isn't a dependency inside the set
- `rccl` starts cpu bound then drops to a single core ~halfway through to very slowly link everything.
- `hipblaslt` is memory bound and may benefit from building as an explicit target followed by returning to the full build
- 'worker' builder that does not have `big-parallel` as a property it will happily chew through the smaller packages while expensive packages are processed by your main machine. (harder to do, requires remote workers or vm's)

Using `-j 1` is safe but slow. `-j 2 --keep-going` can make progress even if one of the builds fails on oom.
