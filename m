From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt-libc: disable arm optimized fp
Date: Mon, 28 Dec 2026 16:27:15 +0000
Message-ID: <607760.c8156848051@nixpkgs.nixlore.dev>
In-Reply-To: <607760@nixpkgs.nixlore.dev>
References: <607760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607760#issuecomment-8156848051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that perhaps the right thing to do in general is to build all LLVM tools with LLVM toolchains - on all platforms (not just when `hostPlatform.isAarch32`). However that's a change that would require the approval of the @NixOS/llvm team. The change I propose here is more minimal, and can even reach branch `master` straight away if we don't mind a slightly less explicit Nix code in the expression.
