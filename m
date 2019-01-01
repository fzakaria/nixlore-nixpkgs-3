From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Tue, 01 Jan 2019 14:32:42 +0000
Message-ID: <53143.rc244639147@nixpkgs.nixlore.dev>
In-Reply-To: <53143.rc244638785@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev> <53143.rc244638785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#discussion_r244639147
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
> @@ -2,6 +2,17 @@
>  , searchNixProfiles ? true
>  }:
>  
> +let
> +
> +  # Source for u-deva.cmap and u-deva.cset: use the Marathi
> +  # dictionary like Debian does.
> +  devaMapsSource = fetchTarball {

`fetchurl` gives me the plain tarball file but in this case I just need two files from the extracted tarball.

I could use `fetchurl` and extract the files in manually `postInstall`, though, if that’s preferrable?
