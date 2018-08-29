From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 29 Aug 2018 20:31:14 +0000
Message-ID: <45075.c417095546@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-417095546
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried with both 34 and 36 on 4.14, no dice. I also moved the ESP to /dev/sda1, thinking the partition detection is the problem, but that still emits the same errors.

I also did all of the above after manually flashing to the latest firmware, thinking the ACPI tables might be different in the newer firmware version and it might provide the `_SB_.PCI0._UID` method, but it doesn't. `/sys/devices/pci0000:00/firmware_node/uid` is just not a thing on this machine.
