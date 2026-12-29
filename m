From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:34:14 +0000
Message-ID: <596488.c8190662920@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8190662920
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229153414.Lw3d9MwO6njP1mdD85lvTGv22_bZwiWkN89qjeyMJGQ@z>

> One thing I would like to note about [andre4ik3@3c2ae7e](https://github.com/andre4ik3/nixpkgs/commit/3c2ae7e85b0c2a6df3339f89665e81cbfee49ab9) is we can use `llvmPackages` because LLVM 23 is the default now. It’s preferred not to pin the LLVM version unless it’s _required_ to build something (typically because the package links against libclang or libLLVM and doesn’t support the newer version).

Yep that's an old commit, in my [tip](https://github.com/andre4ik3/nixpkgs/commit/bc7273feff6d421a3aba3edc1162f85d0e37337d) I changed it to unpinned. I made that 2 weeks ago before LLVM 23 was default in master

Also, should I make separate PR for https://github.com/andre4ik3/nixpkgs/commit/0106d1db5424a65d84903799e7734321bfcb1831 or @reckenrode you could put it into https://github.com/NixOS/nixpkgs/pull/596152? tbh it can just be `$out/lib/wine/aarch64-unix/wine.app` instead of a for-loop with `*`
