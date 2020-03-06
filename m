From: "Meinersbur" <Meinersbur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc2 -> rc3
Date: Fri, 06 Mar 2020 18:47:48 +0000
Message-ID: <81819.c595907074@nixpkgs.nixlore.dev>
In-Reply-To: <81819@nixpkgs.nixlore.dev>
References: <81819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81819#issuecomment-595907074
X-GitHub-Login: Meinersbur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The major question is whether Polly is in `clang` by default and how it should be activated via `cmake` if not.

Polly is built in the `all` target with `LLVM_ENABLE_PROJECTS=polly` or `LLVM_ENABLE_PROJECTS=all`. It is also added to clang (and opt/bugoint) if  `LLVM_POLLY_LINK_INTO_TOOLS=ON`, by creating a dependency to `getPollyPluginInfo`.

There were bugs with dylibs before. See https://github.com/llvm/llvm-project/issues/120
