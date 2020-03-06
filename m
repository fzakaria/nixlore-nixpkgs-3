From: "Meinersbur" <Meinersbur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc2 -> rc3
Date: Fri, 06 Mar 2020 18:39:13 +0000
Message-ID: <81819.c595903663@nixpkgs.nixlore.dev>
In-Reply-To: <81819@nixpkgs.nixlore.dev>
References: <81819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81819#issuecomment-595903663
X-GitHub-Login: Meinersbur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't now what `nix-build` does. We cherry-picked into rc3 that LLVM_POLLY_LINK_INTO_TOOLS defaults to ON when polly is in LLVM_ENABLE_PROJECTS. `LINK_POLLY_INTO_TOOLS` and `WITH_POLLY` was internal before and should not have been set directly. After https://reviews.llvm.org/D61446, they do not exist anymore.

What cmake variables does `nix-build` set? I suggest to clean them up. Does the nix package apply any additional patches (like debian)?
