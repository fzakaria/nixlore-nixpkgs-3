From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Fri, 03 Nov 2017 13:22:36 +0000
Message-ID: <31110.c341701581@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#issuecomment-341701581
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you could just update the `beaglebone` in-place.

On my TODO list is to eventually figure out a way to move the platform-specific defconfig names to the kernel expressions themselves (i.e. `linux-rpi.nix', `linux-beagleboard.nix`) so that you don't need to do both:
````
    nixpkgs.config.platform = lib.systems.platforms.raspberrypi2;
    boot.kernelPackages = pkgs.linuxPackages_rpi;
````
... because typically if you specify only one of those lines, the end result is something unexpected.
