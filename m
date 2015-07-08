From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] llvmlite: init at 0.6.0 - work in progress
Date: Wed, 08 Jul 2015 16:15:15 +0000
Message-ID: <8708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8708
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to make a package of [llvmlite](https://github.com/numba/llvmlite), which seems to be a bit more challenging than the average Python package. llvmlite is an important prerequisite for the [numba](https://github.com/numba/numba) JIT.

The environmental variable `LLVM_CONFIG` needs to be set to the path that `llvm_config` resides in. Aside from this, the [docs](http://llvmlite.pydata.org/en/latest/install/index.html) don't mention any further configuration.

Unfortunately, when building, the headers cannot be found:
`fatal error: llvm/Config/config.h: No such file or directory`

I've tried setting `C_INCLUDE_PATH` to the directory with the headers by appending this value to `makeFlags` without success.

Any suggestions?

[ci skip]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8708
base-commit: 1bbcaf2eaf90ae75cacecf5150092a1163e6b6f8
