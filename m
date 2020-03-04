From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Wed, 04 Mar 2020 12:52:18 +0000
Message-ID: <81537.rc387646111@nixpkgs.nixlore.dev>
In-Reply-To: <81537.rc387439071@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev> <81537.rc387439071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#discussion_r387646111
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

@marsam Thanks for testing on darwin!

I'm wondering if we can get an upstream fix for this issue. GDAL looks like a very active, well-maintained project that is tested on numerous platforms including MacOS X. It's possible there's already an upstream commit that addresses this issue; there have been 20 non-merge commits on the release/3.0 branch since v3.0.4 was released on Jan 28.

Also, from hydra, it looks like v3.0.3 was building successfully for darwin and there were only 15 non-merge commits between v3.0.3 (tagged Jan 8, 2020) and v3.0.4 (tagged Jan 28, 2020). So, if it hasn't already been fixed, it might not be too hard to bisect and report the issue. I would be happy to do this, but I do not have access to a darwin system.

Perhaps OfBorg would be of some help here, although I do not currently have access.

What do you recommend?
