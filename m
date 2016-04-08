From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Fri, 08 Apr 2016 12:29:07 +0000
Message-ID: <14417.c207412079@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207412079
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course it was pasystray from my profile. But is this a good excuse for breaking?

This is a fair point.

One way we could fix this issue without breaking existing packages is to patch GTK 2 and 3 to search NIX_PROFILES for an immodules.cache file. I patched Qt 5 this way for its plugins. We could have GTK search each profile for a file `$PROFILE/etc/gtk-{2,3}.0/immodules.cache`. This simultaneously solves the backwards-compatibility problem, it allows users to override the system immodules.cache, and it works on non-NixOS systems.

EDIT: There's one other option, which upstream alluded to: hardcode the choice of input method at compile time and ship a binary cache with I-Bus as the default. (Realistically, I-Bus is the only mature, modern input method on Linux.) I think we should seriously consider this option. As a distribution, it's our job to be software integrators for our users, i.e. to provide a _distribution_ not a mere binary cache. I think this point is usually lost in Nixpkgs. The "throw all possible options at the user" approach isn't responsible. This is not Gentoo or LFS.
