From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sun, 09 Apr 2017 10:50:57 +0000
Message-ID: <24733.rc110538241@nixpkgs.nixlore.dev>
In-Reply-To: <24733.patch.bbea75bcc75f@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev> <24733.patch.bbea75bcc75f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#discussion_r110538241
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13658,13 +13665,18 @@ with pkgs;
> [...]
> -  inherit (callPackages ../applications/networking/browsers/firefox {
> -    inherit (gnome2) libIDL;
> -    libpng = libpng_apng;
> -    enableGTK3 = false;
> -    python = python2;
> -    gnused = gnused_422;
> -  }) firefox-unwrapped firefox-esr-unwrapped;
> +  firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {

This applies `callPackage` to something that isn't a package.
