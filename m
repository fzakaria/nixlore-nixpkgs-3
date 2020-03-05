From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Thu, 05 Mar 2020 15:00:13 +0000
Message-ID: <81537.rc388348417@nixpkgs.nixlore.dev>
In-Reply-To: <81537.rc387439071@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev> <81537.rc387439071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#discussion_r388348417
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

As a follow-up, here are some related questions (not sure the best way to answer):

1. Does the HFS+ unicode issue still exist with Apple's newer APFS filesystem? It seems to handle unicode differently. See https://en.wikipedia.org/wiki/Apple_File_System.

2. Are the hydra builders for darwin configured with HFS+ or APFS?

3. Assuming the darwin builders access a shared source cache (as suggested above), would the packages be flagged as corrupt by a nix verify on the darwin builders?

I'm just trying to understand the issue a little better. It seems that the workaround of deleting files with unicode filenames only appears in a few packages. I'm wondering if unicode filenames with normalization issues are exceedingly rare, or the issue is being masked some other way.
