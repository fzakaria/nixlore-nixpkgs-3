From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Tue, 02 May 2017 01:58:25 +0000
Message-ID: <25075.c298478866@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-298478866
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra ,

> Regarding inclusion in enableAllFirmware, could this package conflict with the full nvidia package? (E.g. cause nvidia.ko to use firmware from this package, which might be a different version of the upstream package.)

The firmware is now located in ```lib/firmware/nouveau``` instead and only those models we specifically link end up in ```lib/firmware/nvidia```.

This way we don't inadvertently use the this firmware.

If ```linux-firmware``` starts carrying firmware for older nvidia cards we should get a collision.
