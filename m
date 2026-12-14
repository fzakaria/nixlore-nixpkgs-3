From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 14 Dec 2026 10:22:31 +0000
Message-ID: <598757.c7695341348@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7695341348
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214102231.I_O0KlfPHRTqcjj_yLN1sa-8IfVmGjqPHu9-lmFGtnU@z>

1. Confirmed. Base package builds full set, tests do not. Will address in a followup PR. I want to preserve the [ ] case for the base package so the fix will look a little different.
2. Nice catch, looks like swapping in `openblas` works, I'll include it in a follow up PR. Possible this is a bug in the `lapak-reference` packaging and how it handles 64 bit builds. Similar error came up for the `hipblas` test during it's compile. 
3. Caught in followup work getting `spirv` support and it's test `clr/test-isa-compat.nix` working. Will cover in that PR.

4/5. Ack. Will leave these to you or someone with available hardware as a follow up.
