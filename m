From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Sat, 13 Oct 2018 07:11:50 +0000
Message-ID: <47987.rc224952048@nixpkgs.nixlore.dev>
In-Reply-To: <47987.patch.6837d0d5c98a@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev> <47987.patch.6837d0d5c98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#discussion_r224952048
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -0,0 +1,39 @@
> [...]
> +podofo, poppler, poppler_data, python2, harfbuzz, qtimageformats, qttools }:
> +
> +let
> +  pythonEnv = python2.withPackages(ps: [ps.tkinter ps.pillow]);
> +  revision = "22716";
> +in 
> +stdenv.mkDerivation rec {
> +  name = "scribus-${version}";

The package name should be: `scribus-unstable-2018-10-13`. You could also add a suffix is you want.
