From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm-embedded GCC breaks Zephyr RTOS on nRF51 (Cortex-M0)
Date: Sat, 15 Jun 2019 03:05:20 +0000
Message-ID: <63143.c502329430@nixpkgs.nixlore.dev>
In-Reply-To: <63143@nixpkgs.nixlore.dev>
References: <63143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63143#issuecomment-502329430
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, its definitely calling the right toolchain. Zephyr uses `GNUARMEMB_TOOLCHAIN_PATH` to find GCC and binutils. I have looked at make's verbose output to confirm this. I also think the build would fail quickly if it tried to use an x86_64 toolchain.
