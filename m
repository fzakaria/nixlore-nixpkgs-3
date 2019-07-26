From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite{,-analyzer}: 3.28.0 -> 3.29.0
Date: Fri, 26 Jul 2019 07:43:56 +0000
Message-ID: <65402.rc307623739@nixpkgs.nixlore.dev>
In-Reply-To: <65402.patch.0af5307d5cf2@nixpkgs.nixlore.dev>
References: <65402@nixpkgs.nixlore.dev> <65402.patch.0af5307d5cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65402#discussion_r307623739
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
>      "-DSQLITE_SECURE_DELETE"
>      "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
>      "-DSQLITE_MAX_EXPR_DEPTH=10000"
> +    # Release notes for 3.29.0 say this is recommended
> +    # https://www.sqlite.org/compile.html#rcmd
> +    "-DSQLITE_DQS=0"

I wonder about the comment here (should go into the commit message rather) since our settings don't follow all the recommendations, for instance they recommnad DSQLITE_MAX_EXPR_DEPTH=0 Shouldn't we update others as well  ?
