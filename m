From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Tue, 21 Apr 2020 22:46:37 +0000
Message-ID: <78090.c617451758@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-617451758
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr On my Raspberry PI, when I change `boot.loader.raspberryPi.firmwareConfig` and run `nixos-rebuild switch` the config.txt on the /dev/sda1 partition does not get changed at all. Is this what this pull request tries to solve?

Shouldn't the content of /dev/sda1 be replaced on every `nixos-rebuild switch`?

I stumbled upon this while trying to bring a RPI Kisok to work using NixOS and also requested for help here: https://discourse.nixos.org/t/raspberry-pi-3-official-touch-screen-not-working/5735/5?u=vancoding
