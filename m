From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 14 Nov 2018 19:49:58 +0000
Message-ID: <24711.c438794875@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-438794875
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up I ran into this trouble as well but hit some more issues via #31999 after upgrading to nixos-19.x. Fixes for me included bumping my kernel version up to 4.18 and 4.19 and including `"i915"` in the `boot.initrd.availableKernelModules` list (this was in response to a `intel: waited 2020ms` error and `i915.ko` not being found. I also added `"acpi"` and `"fb"` to appease some xserver warnings (including a permissible "FATAL: fbcon not found").

I know these aren't strictly hybrid graphics issues, but they did come up on the intel side with my System76 Oryx Pro (with a GTX1070) so I thought I might share.
