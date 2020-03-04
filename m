From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Wed, 04 Mar 2020 13:38:16 +0000
Message-ID: <81537.rc387670505@nixpkgs.nixlore.dev>
In-Reply-To: <81537.rc387439071@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev> <81537.rc387439071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#discussion_r387670505
X-GitHub-Login: marsam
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

Unfortunately it's an issue in HFS+ which does unicode normalisation, which is not the case in other filesystems commonly found in Linux https://github.com/NixOS/nix/issues/847. 
>there were only 15 non-merge commits between v3.0.3 (tagged Jan 8, 2020) and v3.0.4 (tagged Jan 28, 2020)

Curiously, `v3.0.3` also yields a different hash. I guess the hydra builders share a cache of the sources, and the darwin builder finding the hash already in the cache, didn't calculate it again.

Since it's an issue in _our_ side, I'm inclined to patch it here
