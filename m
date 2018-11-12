From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmmer: 3.1b2 -> 3.2.1
Date: Mon, 12 Nov 2018 21:39:27 +0000
Message-ID: <50284.c438037569@nixpkgs.nixlore.dev>
In-Reply-To: <50284@nixpkgs.nixlore.dev>
References: <50284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50284#issuecomment-438037569
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on aarch64 [worked before](https://hydra.nixos.org/job/nixpkgs/trunk/hmmer.aarch64-linux).

Upstreams stataement in the changelog:

> HMMER3 now strictly requires either SSE2 or bigendian Altivec/VMX SIMD vector support, meaning we only support x86 AMD/Intel (Linux, OS/X) and PowerPC AIX. Previously we also had a “dummy” implementation in portable pure C, so if your platform didn’t have support for our SIMD vectorization code, you could still at least build HMMER and use it for non-compute-intensive stuff. Maybe that’d be useful to someone, I thought. Instead, though I plastered health warnings all over it — the dummy is >100x slower, don’t use the dummy implementation, it was written by trolls —  packagers packaged it, and benchmarkers benchmarked it and published papers that used it. I decided it was causing more trouble than good.

So its probably reasonable to just drop aarch64 support if upstream doesn't support it.
