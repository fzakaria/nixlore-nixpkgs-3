From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 21:27:27 +0000
Message-ID: <596488.c7424706164@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7424706164
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204212727.fBeHmYC4_geFjPniVv3cFqSkJh5-eR-aJK-CvwE0cV8@z>

If we need to use LLVM 23, I can hardcode it in the llvm-ming toolchain package. It’s better that Wine works correctly than to avoid building another LLVM in Nixpkgs. Anyway, LLVM 23 should already be built and cached for Rust. The way LLVM is packaged means we only rebuild the target-specific libraries. Clang and LLVM itself are simply re-wrapped for the new target.

Once https://github.com/NixOS/nixpkgs/pull/597544 is merged, I will open the PR to switch Wine to building with our own LLVM packages. That work is done and waiting. One of the delays for that PR was making sure everything built and worked.
