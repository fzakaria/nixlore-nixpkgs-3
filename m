From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: init at 1.1.9
Date: Fri, 27 Jan 2017 12:08:37 +0000
Message-ID: <22165.rc98191200@nixpkgs.nixlore.dev>
In-Reply-To: <22165.rc98190735@nixpkgs.nixlore.dev>
References: <22165@nixpkgs.nixlore.dev> <22165.rc98190735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22165#discussion_r98191200
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pgroonga/default.nix b/pkgs/servers/sql/postgresql/pgroonga/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Is a PostgreSQL extension to use Groonga as the index";
> +    longDescription = "PGroonga is a PostgreSQL extension to use Groonga as the index. PostgreSQL supports full text search against languages that use only alphabet and digit. It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on. You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.";
> +    homepage = https://pgroonga.github.io/;
> +    license = licenses.postgresql;

Are you sure? See licence section: https://pgroonga.github.io/

> PGroonga is released under PostgreSQL license that is similar to BSD license and MIT license.
