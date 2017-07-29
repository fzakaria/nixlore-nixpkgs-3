From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Sat, 29 Jul 2017 07:08:07 +0000
Message-ID: <27602.c318810061@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-318810061
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I didn't think it would work, but flashing the same `u-boot` that you're using (`U-Boot 2015.07-rc2-g78c8468 (Nov 09 2016 - 19:39:36 -0800)`) and setting those `u-boot` environment variables **does** work for me as well; I can see all 4 CPUs using your new install image!

That seems awfully fragile, though. I suspect that if you try a different NVIDIA `u-boot` that you will not see all 4 CPUs. I tried the L4T R23.1.1 release, and the L4T R28.1 release, and neither activates all 4 CPUs.
