From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 10:18:56 +0000
Message-ID: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has two purity advantages:

- This makes `uname -m` return the processor architecture we're building
  for, not the architecture the build is running on. This mainly
  affects ARM, where we want to build armv6l packages on an armv7l
  package. The v7 processors are very capable of executing v6 code,
  but many build systems will look at `uname -m` and decide to do
  different things based on the result. Examples:
    - coreutils & openssl both add some ARMv7-specific FPU optimization
      flags to gcc's command line which causes the binaries to SIGILL
      on ARMv6 processors.
    - The emacs, perl & ruby builds  create machine-specific directories
      like `$out/libexec/emacs/25.1/armv6l-unknown-linux-gnueabihf`

  Both of these are now fixed. And no, unlike PER_LINUX32 (which
  makes `uname -m` report `i686` when run on x86_64) there is no kernel
  option to achieve the same thing for returning armv6l on a ARMv7.

- Some packages like Xorg capture the kernel version where the build
  was done (it prints "Build Operating System: Linux 4.4.45 x86_64"
  to the logs). This improves binary reproducibility of such packages.

I've added this just for Linux for now (as it ended up requiring tweaking the bootstrap stages to get it right) but in principle it could be added for Darwin as well if there's a use case.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25240
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
