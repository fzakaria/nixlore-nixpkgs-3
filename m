From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc: Check if forcing LLVM for musl builds is still necessary
Date: Sat, 11 May 2019 02:21:22 +0000
Message-ID: <61262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61262
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #42455 the GHC builds were changed so that using `musl` implies compiling with LLVM.

The reason was:

> Without this build fails complaining unable to find LLVM

We should check whether this is still the case, and if not, whether we should move back to GCC.

There's nothing wrong with using LLVM here, but using GCC would be the more standard and better-tested code path on Linux, so it may make sense for the musl build to not change 2 things at once (libc + compiler), as already changing one can sometimes reveal new bugs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61262
