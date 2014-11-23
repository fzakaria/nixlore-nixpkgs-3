From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Sun, 23 Nov 2014 10:40:37 +0000
Message-ID: <5070.c64113624@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64113624
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need both the short and long lived branches, 340.xx is technically a legacy driver for devices that have not yet been deemed legacy.  343.xx and above have dropped support for a number of cards so not having both branches will cause more issues.  I have been working on repackageing the nvidia drivers to handle all supportable branches (173.xx, 304.xx, 340.xx, 343.xx+).  Currently some binaries are not even installed that are packaged with certain versions of the nvidia driver that I am working on adding and getting working correctly, however it will take a while for me to finish this.

Short lived should become the default because it is the branch to support all current and future devices, long lived a legacy branch that only receives bug fixes, nvidia just doesn't call it legacy.

Unless you refactor the builder script to be generic and handle multiple versions, you need separate builders for both branches because future changes will at some point cause breakage.

I would for simplicity name the 340.xx branch 'legacy340' instead of 'long-lived-branch', it will only cause more confusion having different naming schemes.
