From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 09 Jan 2020 23:41:11 +0000
Message-ID: <63720.c572807528@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-572807528
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @cmacrae, this message is a bit misleading as the raspberry pi image builder is piggy-backing on the infrastructure of the generic images builder.

In the non-generic raspberry pi 4 use case, you have to use the FAT partition for /boot.

You can increase its size using [`sdImage.firmwareSize`](https://github.com/NixOS/nixpkgs/blob/80223b04c827480ffbd14a176aa812f30943a64b/nixos/modules/installer/cd-dvd/sd-image.nix#L75-L82).

The sd image generation infrastructure is extremely coupled with how the generic images are intended to be built.
