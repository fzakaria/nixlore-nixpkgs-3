From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Wed, 04 Mar 2020 14:09:56 +0000
Message-ID: <81537.rc387689010@nixpkgs.nixlore.dev>
In-Reply-To: <81537.rc387439071@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev> <81537.rc387439071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#discussion_r387689010
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -7,13 +7,13 @@ with stdenv.lib;
> [...]
> +  version = "3.0.4";
>  
>    src = fetchFromGitHub {
>      owner = "OSGeo";
>      repo = "gdal";
>      rev = "v${version}";
> -    sha256 = "1rbyxmgmp27a5wvm4g70jr79bazhdl8q9rcch2b78m73njdv73xa";
> +    sha256 = "00a7q9wv8s1bmdhqxvixkq2afr8aibg3pkc76gg50r8lavf6j84c";

Thanks for the clarification.

It seems unfortunate to lose the benefit of a set of tests across all platforms, especially since the test file names do not all contain unicode characters -- and new test files might get added in future GDAL releases.

Is there any way to make the patch platform-dependent?
