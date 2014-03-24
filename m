From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 21:07:37 +0000
Message-ID: <2020.c38501199@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38501199
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is huge and does add new algorithms (I skimmed it now again). Whether it uses some patented stuff is hard to say, especially for people like me who don't know the insides of freetype. Browsable updated version of the patch (we use older but analogical): https://github.com/bohoomil/fontconfig-ultimate/blob/pkgbuild/01_freetype2-iu/infinality-2.5.3.patch

Anyway, it might be dangerous to use anything similar to ClearType, I don't know.

I'm just trying to work out a good way of allowing the user to choose without rebuilding everything. Having a _global_ lib override is a fragile solution, and per-package wrappers are cumbersome. From patent point of view, any idea whether it is a problem if you have the algorithms compiled in but subpixel rendering is disabled?
