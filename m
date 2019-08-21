From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Wed, 21 Aug 2019 11:44:04 +0000
Message-ID: <67113.c523420460@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-523420460
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modern Intel CPUs, which run on the `intel_pstate`driver, treat frequency limits more like a recommendation. The on-chip thermal management unit eventually decides about the (max) clock frequency. One reason may be that more than one core is active ([see here](https://en.wikichip.org/wiki/intel/core_i9/i9-9900k#Frequencies)).

@davidak Can you get a higher clock frequency with a different Linux distribution?
