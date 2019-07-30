From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite{,-analyzer}: 3.28.0 -> 3.29.0
Date: Tue, 30 Jul 2019 22:44:53 +0000
Message-ID: <65402.rc308975169@nixpkgs.nixlore.dev>
In-Reply-To: <65402.rc307623739@nixpkgs.nixlore.dev>
References: <65402@nixpkgs.nixlore.dev> <65402.rc307623739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65402#discussion_r308975169
X-GitHub-Login: dtzWill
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

Good question, the reasoning for these particular settings (where deviating from upstream) is unknown :/.  Perhaps answers could be found with some git history spelunking but even better would be if we documented the purpose/scope/validation-still-needed (perhaps these parameters help one guy's use case but are terrible for other folks'? who can say....).

In short I suppose we should push the technical debt further down the road and leave the options as-is? :(
