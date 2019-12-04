From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Wed, 04 Dec 2019 04:02:58 +0000
Message-ID: <68809.c561466845@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561466845
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To run the latest kernel, add to your `configuration.nix`:

    boot.kernelPackages = pkgs.linuxPackages_latest;

The following line is no longer necessary as the Navi10 firmware is included in `firmware-linux-nonfree` package:

    hardware.firmware = [ pkgs.amdgpu-navi10-firmware ];

Instead you should use the following line, which installs `firmware-linux-nonfree`:

    hardware.enableRedistributableFirmware = true;

I'm not entirely sure how necessary setting the `services.xserver.videoDrivers` is, but I do it for good measure:

    services.xserver.videoDrivers = [ "amdgpu" ];
