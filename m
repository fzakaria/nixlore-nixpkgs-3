From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.7-docutils: build fix on darwin
Date: Wed, 17 Apr 2019 23:48:10 +0000
Message-ID: <59758.rc276474207@nixpkgs.nixlore.dev>
In-Reply-To: <59758.rc276448239@nixpkgs.nixlore.dev>
References: <59758@nixpkgs.nixlore.dev> <59758.rc276448239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59758#discussion_r276474207
X-GitHub-Login: virusdave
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

I don't know, to be honest.  All I know is what i put above: without `LC_ALL` the build fails; with it set it succeeds.  I just followed the instructions on the website linked above :)
