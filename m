From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Wed, 03 Feb 2021 09:38:11 +0000
Message-ID: <79370.c772371238@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-772371238
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I tried adding support for this into `nixos/modules/hardware/device-tree.nix`, essentially just running `$CC -E -I$kernelSrc/scripts/dtc/include-prefixes` before running `dtc`, but gave up in finding the right set of cli arguments to pass to $CC by staring at other Makefiles.
> 
> Maybe someone in here feels a bit more brave and wants to add this. It'd certainly be very useful.

That would be welcome addition and was discussed on IRC some time ago. I might try to incorporate it to the next PR related to this and `raspberrypi` support - I'm considering adding something like `hardware.deviceTree.raspberryPi` that would use `dtmerge`.
