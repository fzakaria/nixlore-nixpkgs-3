From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dotfiles: 0.6.3 -> 0.6.4
Date: Fri, 08 Sep 2017 19:05:58 +0000
Message-ID: <29066.rc137867563@nixpkgs.nixlore.dev>
In-Reply-To: <29066.patch.6a4be4aeb50e@nixpkgs.nixlore.dev>
References: <29066@nixpkgs.nixlore.dev> <29066.patch.6a4be4aeb50e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29066#discussion_r137867563
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dotfiles/default.nix b/pkgs/applications/misc/dotfiles/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, python27Packages }:

Is explicitly python27 needed, or could it also potentially work with other versions of Python? We try to stay as generic as possible, so `pythonPackages` has preference, but if it doesn't work with 3.x, then `python2Packages` (or `python27Packages`, that doesn't really matter anymore) should be used.
