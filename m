From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Thu, 10 Dec 2026 19:52:19 +0000
Message-ID: <598757.c7598497494@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7598497494
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210195219.e0oQ2iXwggns5whHie3U6as50OZj7pSyCF42RGrdZCU@z>

Builds are progressing...
  - Done, all OK: hipblaslt in 7.7h, composable_kernel in 7.9h, hipblas in 5.0h (most of that is rocblas, built as part of it), hipfft in 2.5h (rocfft), migraphx in 2.5h, hipsparselt in 47min and hiprt in 19min. Everything else took seconds because it had
    already been built as part of those.
  - Building now: mivisionx, 12% into its rpp kernels.
  - Left: 52 packages, but rocblas, rocfft, rocsolver, rocsparse, rocmlir and the llvm parts were already built for the packages above, so they'll take seconds. The ones that still take real time are mivisionx/rpp, rccl, rocshmem, rdc, rocwmma,
    rocalution, and aotriton last. That's my guess of 6–10 hours, then the gfx906-only hipblaslt and miopen rechecks.

My guess would be ~2 more days ...
