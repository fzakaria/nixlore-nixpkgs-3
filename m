From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xkbvalidate: Use $CC instead of hardcoded gcc
Date: Wed, 14 Aug 2019 22:03:48 +0000
Message-ID: <66648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66648
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially didn't use `$CC` because I thought this would be GCC specific, but it turns out that Clang actually accepts `-std=gnu11`.

So using `$CC` here might not work on compilers other than Clang or GCC, but at the moment those are the compilers we typically use in nixpkgs, so even if we'd use some other compiler it *might* even work there.

I've tested this by compiling against `clangStdenv` with both `$CC` and `clang` hardcoded and it works.

This was reported by @dkudriavtsev on IRC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66648
base-commit: bc0072305bfb0203c7624cf3a78b0ed533c590fe
