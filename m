From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Mon, 07 Dec 2026 15:09:51 +0000
Message-ID: <598316.c7486353431@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7486353431
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207150951.rYeASIiU1-VvB1EPqCNM2itS_6WIWn2BIji3hIURZqg@z>

> @reckenrode Sounds like a plan. May be even in this case worth to compile linux side of wine with llvm as well. (although I see no benefits on it, and some doubts, like wine developers rely on some gcc behaviour in cross-part)

I added an `llvmSupport` flag. I’d like to keep this scoped to MinGW, so optionally building the native parts of Wine with LLVM instead of GCC can be done in another PR if there’s someone who wants to do that.

This PR now should preserve the status quo on x86_64-linux while allowing aarch64-linux (and eventually Darwin) to use LLVM from Nixpkgs with support for ARM64EC. Additionally, x86_64-linux can use LLVM if desired.
