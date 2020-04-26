From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi fails to load firmware on stable kernel (5.4) and latest (5.6)
Date: Sun, 26 Apr 2020 09:43:30 +0000
Message-ID: <85377.c619519213@nixpkgs.nixlore.dev>
In-Reply-To: <85377@nixpkgs.nixlore.dev>
References: <85377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85377#issuecomment-619519213
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Philipp-M I suspect this is because the kernel module is already loaded in the initramfs, where the firmware is not yet available. Try removing the `boot.initrd.kernelModules` line, so that the module will be detected automatically in stage-2. Or do you need WiFi before boot is completed for arcane reasons? :)

EDIT: you can test this in your booted system by running `sudo rmmod iwlwifi && sudo modprobe iwlwifi` and seeing if it finds the firmware then
