From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of all supported video drivers?
Date: Tue, 28 Mar 2023 03:33:06 +0000
Message-ID: <24801.c1486153007@nixpkgs.nixlore.dev>
In-Reply-To: <24801@nixpkgs.nixlore.dev>
References: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801#issuecomment-1486153007
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found my way around this. There are multiple drivers for multiple vendors: there is kernel gpu driver - some manufacturers have several; there is xorg driver which is 2d driver (xf86-), invoking which mainly forces kernel to load kernel driver; and there are opengl and vulkan libraries, that fit specific kernel driver.

The best place to sort things out is probably this Archlinux table: https://wiki.archlinux.org/title/Xorg#Driver_installation
So, for example if you have an old AMD card "R260" then your kernel driver should be "radeon" and matching xorg driver should be "ati".  The rest is covered by few NixOS wiki articles that have hints specific to NixOS (Video, AMDGPU etc).
