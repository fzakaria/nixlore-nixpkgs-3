From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 09 Dec 2026 03:15:49 +0000
Message-ID: <598757.c7539065886@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7539065886
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209031549.iwCqaHqoUEQybgCbioXiFke1Snai5Q4Z0M-qDZU9PRc@z>

Build with clr changes succeeds (~7 hours on the 64GB machine :upside_down_face: for `hipblaslt`) 
New commits:
- https://github.com/NixOS/nixpkgs/pull/598757/changes/93faf7766d62d4b9c860744e0d3318063482a7ee opencl-cts change
- https://github.com/NixOS/nixpkgs/pull/598757/changes/0f830e55b0b1fd6a7755ca5aa29df1f4ca4caf0e fix libdivide packaging issues
- https://github.com/NixOS/nixpkgs/pull/598757/changes/3ae6b4a55f487498229cc1c8a397e0bf8c283165 string interpolation changes (largely where flags are already being changed, not a complete pass)
- https://github.com/NixOS/nixpkgs/pull/598757/changes/4b6c3e5ae49feee1c2147c72bc150f1e409d250f add back removed architectures
- https://github.com/NixOS/nixpkgs/pull/598757/changes/aab96dc1a0b0abd66aca99d81036416961cf9d36 remove broken updater script reference for `frugally-deep` (package is effectively pinned to the test, updates will break it)
- https://github.com/NixOS/nixpkgs/pull/598757/changes/e9d2c51f2bf9199092857082515118c0a1e041a9 duplicate /7 `rccl` change on master for /10
- https://github.com/NixOS/nixpkgs/pull/598757/changes/10a6c1a45181310dcd3971fdfb6bd29283b9c072 remove `gpuTargets` filtering for `miopen`
