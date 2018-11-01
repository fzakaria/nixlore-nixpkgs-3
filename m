From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel Wireless 7260 not detected
Date: Thu, 01 Nov 2018 17:59:42 +0000
Message-ID: <49580.c435129405@nixpkgs.nixlore.dev>
In-Reply-To: <49580@nixpkgs.nixlore.dev>
References: <49580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49580#issuecomment-435129405
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more complete if someone finds this issue later:
`hardware.enableRedistributableFirmware = true` allows your system to pull [`firmwareLinuxNonfree`](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/) which in turn gives you the firmware you want.
In this case you were probably missing `iwlwifi-7260-17.ucode`

Also relevant:
https://wireless.wiki.kernel.org/en/users/drivers/iwlwifi
