From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: init at 1.1.9
Date: Fri, 27 Jan 2017 01:45:12 +0000
Message-ID: <22165.rc98132503@nixpkgs.nixlore.dev>
In-Reply-To: <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
References: <22165@nixpkgs.nixlore.dev> <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22165#discussion_r98132503
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pgroonga/default.nix b/pkgs/servers/sql/postgresql/pgroonga/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -D pgroonga.so -t $out/lib/
> +    install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "PGroonga is a PostgreSQL extension to use Groonga as the index. PostgreSQL supports full text search against languages that use only alphabet and digit. It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on. You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.";

This should be broken out in to a shorter description and longer longDescription:https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
