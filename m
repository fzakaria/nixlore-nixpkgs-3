From: "sheganinans" <sheganinans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-cuda cannot find cuda headers.
Date: Wed, 25 Feb 2015 13:07:40 +0000
Message-ID: <6562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6562
X-GitHub-Login: sheganinans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checking for cuda.h... no
configure: error: could not find CUDA headers

---

The configuration process failed to locate your CUDA installation. Ensure that
you have installed both the developer driver and toolkit, available from:

  http://developer.nvidia.com/cuda-downloads

and make sure that "nvcc" is available in your PATH. Check the above output log
and run the command directly to ensure it can be located.

If you have a non-standard installation, you can add additional search paths
using --extra-include-dirs and --extra-lib-dirs. Note that 64-bit Linux flavours
often require both "lib64" and "lib" library paths, in that order.

---

builder for ‘/nix/store/5avwz2kvlws6xzrbb7h8djjnci4qbqcj-haskell-cuda-0.6.5.1.drv’ failed

```

Attempted to fix this with nix-shell -p cudatoolkit6, but no help. Using haskellngPackages.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6562
