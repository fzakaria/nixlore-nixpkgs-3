From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 15:34:30 +0000
Message-ID: <74499.c559536327@nixpkgs.nixlore.dev>
In-Reply-To: <74499@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#issuecomment-559536327
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the first release is in Debian was in 2006 ([commit](https://salsa.debian.org/xorg-team/xserver/xorg-server/commit/76352eb081da211dbb15e90752a6b4e09e4fcc0e)). Arch Linux included the same version in 2009 via [c9f8fec3](https://git.archlinux.org/svntogit/packages.git/commit/trunk/xvfb-run?h=packages/xorg-server&id=c9f8fec3d82375d2848fa14425362e90bbb421d7) ([related issue](https://bugs.archlinux.org/task/15740)) from Debian.

The current version in Arch Linux comes from _The T2 SDE Project_ which is also the current source for this package.
Debian still maintains its own version ([history](https://salsa.debian.org/xorg-team/xserver/xorg-server/commits/debian-unstable/debian/local/xvfb-run)) actively.

Functionally should be still equivalent, but the Debian version uses a more reliable cleanup function and has an improved startup speed.

I just noticed that the Debian version uses a different license (MIT) which needs to be changed.
