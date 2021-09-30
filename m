From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Thu, 30 Sep 2021 04:16:51 +0000
Message-ID: <36947.c930767831@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-930767831
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled on this while debugging https://github.com/NixOS/nixpkgs/pull/136574. The problem is, that recent GCCs add more symbols to `libgcc_s` which are not available in the version copied to `glibc`. In particular this breaks usage of atomics on aarch64, which breaks `llvmPackages_13` and `chromium`. The linker fails with missing symbols, so patchelf is not an option.

A [previous fix](https://github.com/NixOS/nixpkgs/pull/36948) has removed `libgcc` from `glibc` which would solve the problem but was reverted because it caused other issues.

We (@BBBSnowball and I) have explored another option: Instead of removing `libgcc_s`, we have replaced it with the correct version whenever the compiler is replaced in the stdenv. It needs more polish (e.g. it does not fix it for the normal stdenv right now), but it works for llvm:  https://github.com/queezle42/nixpkgs/commit/2cdd8e45881664f40a74d0a729b3b56ddede6bf1
