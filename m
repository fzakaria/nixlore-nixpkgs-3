From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 08:52:28 +0000
Message-ID: <58997.rc272497766@nixpkgs.nixlore.dev>
In-Reply-To: <58997.r223160825@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev> <58997.r223160825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#discussion_r272497766
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/CVE-2018-18751.patch b/pkgs/development/libraries/gettext/CVE-2018-18751.patch
> @@ -0,0 +1,132 @@
> +From dce3a16e5e9368245735e29bf498dcd5e3e474a4 Mon Sep 17 00:00:00 2001

Instead of embedding the patch in the repo we usually try to keep the repository size lower and fetch it from a remote.

The raw patch URI for this one seems to be `https://git.savannah.gnu.org/gitweb/?p=gettext.git;a=patch;h=dce3a16e5e9368245735e29bf498dcd5e3e474a4` and should just work with `fetchurl` / `fetchpatch`. (`fetchpatch` probably doesn't work since `gettext` is used somewhere in the stdenv bootstrapping where there is no `fetchpatch` yet IIRC)
