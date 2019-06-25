From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics not working during NixOS Install
Date: Tue, 25 Jun 2019 05:35:21 +0000
Message-ID: <58275.c505290346@nixpkgs.nixlore.dev>
In-Reply-To: <58275@nixpkgs.nixlore.dev>
References: <58275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58275#issuecomment-505290346
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real issue here is this: if you boot with ```nomodeset``` in the installer, that should be added to ```boot.kernelParams``` in the generated config. I have seen a number of laptops not showing anything on the monitor when using kms.
