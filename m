From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sun, 28 Jun 2020 06:43:18 +0000
Message-ID: <82455.c650706022@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-650706022
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there could be a workaround

> arm_freq=1200, no cpufreq => no timeout

https://github.com/raspberrypi/linux/issues/3046#issuecomment-526678860

EDIT: tested by adding `arm_freq=1200` and blacklisting `raspberrypi_cpufreq` module, still no display.
