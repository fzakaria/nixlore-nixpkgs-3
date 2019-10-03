From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RaspberryPi 3 aarch64 image doesn't boot
Date: Thu, 03 Oct 2019 15:17:09 +0000
Message-ID: <70320.c537991111@nixpkgs.nixlore.dev>
In-Reply-To: <70320@nixpkgs.nixlore.dev>
References: <70320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70320#issuecomment-537991111
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, maybe a stupid question, but are you sure UART is enabled also in the kernel? I think to remember that I had similar issues at some point, and in fact the raspberry was booting fine, but UART was only configured in uboot (or similar) but not in the kernel itself, so I was just seeing `Starting kernel...`. Maybe try to use something like `nmap 192.168.1.0/24` to see if the raspberry pi appears on the network, and eventually change the UART parameters on the kernel line. Maybe https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi can help, with something like `console=ttyS1,115200n8` in kernel params?

When I come back to my rasp I can try to see if I can find the options again.
