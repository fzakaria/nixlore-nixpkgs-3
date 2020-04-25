From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sat, 25 Apr 2020 17:29:10 +0000
Message-ID: <86007.c619413806@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619413806
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you have to pass `autoModules = false` to `buildLinux` to get the downstream 4.4 kernel to compile.

You might also want to try https://github.com/ayufan-rock64/linux-mainline-kernel (which my repo is based on) in the off chance that I left out one of the patches that makes PCIe work.
