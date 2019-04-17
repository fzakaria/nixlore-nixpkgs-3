From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.7-docutils: build fix on darwin
Date: Wed, 17 Apr 2019 21:50:59 +0000
Message-ID: <59758.rc276448239@nixpkgs.nixlore.dev>
In-Reply-To: <59758.patch.e7afecd3d62b@nixpkgs.nixlore.dev>
References: <59758@nixpkgs.nixlore.dev> <59758.patch.e7afecd3d62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59758#discussion_r276448239
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -17,7 +17,7 @@ buildPythonPackage rec {
>  
>    # Only Darwin needs LANG, but we could set it in general.
>    # It's done here conditionally to prevent mass-rebuilds.
> -  checkPhase = lib.optionalString (isPy3k && stdenv.isDarwin) ''LANG="en_US.UTF-8" '' + (if isPy3k then ''
> +  checkPhase = lib.optionalString (isPy3k && stdenv.isDarwin) ''LANG="en_US.UTF-8" LC_ALL="en_US.UTF-8" '' + (if isPy3k then ''

[LANG](https://github.com/NixOS/nixpkgs/blob/f249f32f9e40c472c6085ddf61fb592e28c5118a/pkgs/development/interpreters/python/mk-python-derivation.nix#L93) is set by default now for python packages, I thought that had precedence over LC_*. Does this mean we should perhaps set both?
