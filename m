From: "lambda-11235" <lambda-11235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Tue, 07 May 2019 00:01:59 +0000
Message-ID: <60952.rc281413650@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc281378284@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc281378284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281413650
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  sourceRoot = "base";
> +
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];
> +
> +  patches = [
> +    # "remove gamma name hack" - Can't find `____gammaf128_r_finite` otherwise
> +    # Is likely to be included in next release
> +    (fetchurl {

Changed
