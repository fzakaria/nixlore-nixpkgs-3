From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Sat, 16 Nov 2019 17:06:52 +0000
Message-ID: <73494.c554655427@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-554655427
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it makes sense to add an `hardware.nvidia.powerManagement.enable` attribute along with `powerManagement.systemd.enable` where if you set `hardware.nvidia.power_management.enable` to true then it will set a `powerManagement.systemd` to true? Alternately we could just have it so that if  `powerManagement.systemd.enable` = `true` and `hardware.nvidia.enable` = `true` then it will install the necessary systemd modules as described in the article.

Sounds like a big feature though, should another ticket be made specifically for `systemd` style power management?
