From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build haskell-hmatrix with OpenBLAS instead of ATLAS/liblapack
Date: Wed, 03 Jun 2015 19:34:42 +0000
Message-ID: <6392.c108590527@nixpkgs.nixlore.dev>
In-Reply-To: <6392@nixpkgs.nixlore.dev>
References: <6392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6392#issuecomment-108590527
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've discovered it's actually because our build of OpenBLAS enables 64-bit integers in the interface. Traditionally, BLAS and LAPACK use only 32-bit integers even on 64-bit platforms. Looking around at other packages in Nixpkgs, it seems like packages which depend on OpenBLAS specifically expect the integer width to match the platform pointer width, but packages that depend on a generic BLAS or LAPACK implementation want 32-bit only. I'm in the process of fixing our OpenBLAS thus. I'll open a PR to switch `haskell-hmatrix` soon.

By the way, this comment:

> The Hydra builds of ATLAS and OpenBLAS both have poor performance, but OpenBLAS is easier for users to build locally.

is no longer true! Following Debian's example, I have enabled dynamic architecture detection in our OpenBLAS build. The Hydra-built binaries should be equal in performance to any local build. The build does take slightly longer because it builds every microarchitecture-specific kernel, but the compatibility and performance improvements greatly outweigh the build time increase.
