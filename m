From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 15:44:06 +0000
Message-ID: <596488.c7416316490@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7416316490
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204154406.AU76gr-SKbKPeuVMUDWV4hb8FoUpbS6fXA09Qg4wlUs@z>


> I should hopefully get the PR opened later today. I ended up also having to fix MinGW LLVM support in Nixpkgs, which took some extra time, but we will be able to build both FEX and Wine with LLVM from Nixpkgs.
> 
> See below for a screenshot running Vulkan Caps Viewer from the Vulkan SDK on x86_64. This is using Wine and FEX built with LLVM 23 from Nixpkgs. Thanks for your work on this!


Nice, thanks for going down that rabbit hole! With ARM64EC and MinGW LLVM fixed, the community can also get started on building DXMT 0.81 within Nixpkgs. 

I've got DXMT 0.81 building from [source (0.81-rc.0)](https://github.com/fractuscontext/wine-darwin-nix/tree/main/pkgs/dxmt_0_81) and made the building process Xcode-free [here](https://github.com/fractuscontext/wine-darwin-nix/tree/main/xcrun-metal), with quite some AI-assistance.

LLVM 23 also matters for another reason, as in [here](https://github.com/fractuscontext/wine-darwin-nix/blob/main/docs/secur32-clang-debugging.md)

I'll clean up fex-dlls if Clang 21 + LLVM 23 combo works
