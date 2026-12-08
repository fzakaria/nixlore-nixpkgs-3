From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages_23.compiler-rt (armv7l host)
Date: Tue, 08 Dec 2026 17:18:55 +0000
Message-ID: <599492.c7524927784@nixpkgs.nixlore.dev>
In-Reply-To: <599492@nixpkgs.nixlore.dev>
References: <599492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599492#issuecomment-7524927784
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208171855.PAGHe7WYC3jY-osGRsrArxQCMI3ANX-Lf-1vONeawnI@z>

Thanks, clanker suggested
* `-DCOMPILER_RT_ARM_OPTIMIZED_FP=OFF`
* Proper fix: avoid the ldr = symbol difference GAS accepts the same expression in a .word, so the PIC block can use an explicit literal

Workaround for me is setting `broken = stdenv.hostPlatform.isAarch32;` for `bcachefs-tools` which gets handled gracefully by `nixos-generate-config`
