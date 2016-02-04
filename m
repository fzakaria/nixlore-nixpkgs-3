From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Thu, 04 Feb 2016 15:31:19 +0000
Message-ID: <12759.c179900842@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-179900842
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `libLLVM.so` could be placed in a separate output?

However, looking at http://hydra.nixos.org/build/30758676/contents/1, it appears that we don't actually build static libraries for llvm anymore. So moving libLLVM.so into a separate output would only save a couple dozen megabytes from the runtime closure (basically, the bin/ and include/ directories).
