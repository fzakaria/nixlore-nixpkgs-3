From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-7.0.1 build fails: undefined reference to `__divmoddi4'
Date: Mon, 15 Jul 2019 21:10:17 +0000
Message-ID: <56457.c511571278@nixpkgs.nixlore.dev>
In-Reply-To: <56457@nixpkgs.nixlore.dev>
References: <56457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56457#issuecomment-511571278
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I am seeing this when attempting to compile a custom LLVM 9 override. I think the bootstrap GCC libc doesn't contain the `__divmoddi4` builtin, so LLVM (or possibly the `cmake` setup hook) should be linking against a "full" GCC lib dir instead of stdenv's.
