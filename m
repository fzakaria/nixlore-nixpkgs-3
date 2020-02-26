From: "pkral78" <pkral78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm-embedded GCC breaks Zephyr RTOS on nRF51 (Cortex-M0)
Date: Wed, 26 Feb 2020 16:07:25 +0000
Message-ID: <63143.c591506112@nixpkgs.nixlore.dev>
In-Reply-To: <63143@nixpkgs.nixlore.dev>
References: <63143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63143#issuecomment-591506112
X-GitHub-Login: pkral78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like intermixing both toolchain paths, what is type of the crash, UsageFault UNDEFINSTR ? How about use `gcc-arm-embedded` instead of `pkgsCross.arm-embedded.buildPackages.gcc` ?

Reference https://github.com/NixOS/nixpkgs/issues/51907

Also I'm also thinking about usage of Zephyr SDK directly (wrapped with build FHS) as it is used for Shippable CI in Zephyr PR testing.
