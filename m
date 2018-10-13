From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Sat, 13 Oct 2018 21:37:33 +0000
Message-ID: <47987.rc224972795@nixpkgs.nixlore.dev>
In-Reply-To: <47987.rc224952048@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev> <47987.rc224952048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#discussion_r224972795
X-GitHub-Login: erictapen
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

I pushed the change of the package name (also bumped to newest rev) and kept the old attribute name,
