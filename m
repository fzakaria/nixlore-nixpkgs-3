From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: Fix icu headers include path
Date: Tue, 04 Feb 2020 12:29:27 +0000
Message-ID: <79219.rc374641891@nixpkgs.nixlore.dev>
In-Reply-To: <79219.patch.4e695936081e@nixpkgs.nixlore.dev>
References: <79219@nixpkgs.nixlore.dev> <79219.patch.4e695936081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79219#discussion_r374641891
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
> @@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
>      export PGHEADER="${postgresql}/include/libpq-fe.h";
>      export MSHEADER="${libmysqlclient}/include/mysql/mysql.h";
>      export SQHEADER="${sqlite.dev}/include/sqlite3.h";
> +    export ICU_INCLUDES="-I${icu.dev}/include";

For quick crosschecking see configure script in upstream:

https://github.com/urweb/urweb/blob/master/configure.ac#L94-L98
