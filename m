From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: init at 1.1.9
Date: Fri, 27 Jan 2017 12:05:04 +0000
Message-ID: <22165.rc98190735@nixpkgs.nixlore.dev>
In-Reply-To: <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
References: <22165@nixpkgs.nixlore.dev> <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22165#discussion_r98190735
X-GitHub-Login: grahamc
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

This is actually licensed under the  GNU Lesser General Public License version 2.1. Not sure what to do, since https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix doesn't have that one...
