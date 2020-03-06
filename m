From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Fri, 06 Mar 2020 21:11:20 +0000
Message-ID: <81537.rc389145946@nixpkgs.nixlore.dev>
In-Reply-To: <81537.rc387439071@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev> <81537.rc387439071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#discussion_r389145946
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

@marsam After some research, it seems that there are at least 30 sources fetched from github that include unicode filenames and which are required by darwin packages. Only six currently have an extraPostFetch to remove unicode files.

It's possible that some of the unicode filenames in the other packages end-up hashing "correctly" on darwin. But, maybe the issue is being masked, as you suggest, by a shared source cache. Thus, a hash mismatch is only identified when a darwin user builds one of these packages locally.

Perhaps a separate pull request could be opened to address packages that do not hash correctly on darwin due to unicode filenames (https://github.com/NixOS/nix/issues/847), e.g. "Fix unicode file handling for darwin". This PR could be used to fix/track all affected packages uniformly. Since the number of affected packages seems to be increasing, the extra visibility might lead to a more general solution.

In the meantime, to avoid conflating issues, I think it makes sense to keep this PR as a simple revision update.
