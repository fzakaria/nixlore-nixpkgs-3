From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip, fetchgit: cleanup handling of optional features and whitespace
Date: Sun, 09 Feb 2020 02:53:59 +0000
Message-ID: <79581.rc376750303@nixpkgs.nixlore.dev>
In-Reply-To: <79581.patch.caff18340206@nixpkgs.nixlore.dev>
References: <79581@nixpkgs.nixlore.dev> <79581.patch.caff18340206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79581#discussion_r376750303
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -5,47 +5,46 @@
> [...]
>    downloadToTemp = true;
>  
> -  postFetch =
> -    ''
> -      unpackDir="$TMPDIR/unpack"
> -      mkdir "$unpackDir"
> -      cd "$unpackDir"
> +  postFetch = ''

This should do the same thing without any hash changes or rebuilds, as verified by doing `nix-build -A <something>.src --check` for a bunch of <something>s that use various fetchers.  Same for the fetchgit whitespace indentation cleanup.
