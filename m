From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite{,-analyzer}: 3.28.0 -> 3.29.0
Date: Wed, 31 Jul 2019 02:54:31 +0000
Message-ID: <65402.rc309020867@nixpkgs.nixlore.dev>
In-Reply-To: <65402.rc307623739@nixpkgs.nixlore.dev>
References: <65402@nixpkgs.nixlore.dev> <65402.rc307623739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65402#discussion_r309020867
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

If we change it then better early than right before the release.
SQLITE_MAX_VARIABLE_NUMBER and SQLITE_MAX_EXPR_DEPTH can be explained via https://github.com/NixOS/nixpkgs/pull/36293 .
As for other recommended defaults. Maybe we could just add them one by one across updates in order not to break too many things ?
