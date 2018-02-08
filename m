From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 21:50:23 +0000
Message-ID: <34724.c364259993@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364259993
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at https://github.com/cschwan/sage-on-gentoo/blob/master/sci-mathematics/sage/sage-8.1-r2.ebuild shows that one needs to patch the sage script (that's baaad).

Yeah everything needs patches. I don't understand why sage makes it so much more complicated than other projects, but I'm sure they have reasons.

> I am adding a hostSingular ? false parameter to build with host singular.

Cool, thats a good first step for system packages. Good luck!

> And a shellHook to export out=/tmp into sage otherwise the nix-shell tries to write in the store.

I'm not sure if that's what you mean, but the build deliberately happens in `$out` (in the nix store) instead of the standard /tmp build dir, since `sage` doesn't seperate `make` and `make install`.

Edit: I'm still not quite sure if theres some problem with the singular build in sage. Could you clarify that?
