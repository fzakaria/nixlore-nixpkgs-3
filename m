From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Fri, 03 Apr 2020 09:02:08 +0000
Message-ID: <73720.rc402859859@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#discussion_r402859859
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgsql_http.nix b/pkgs/servers/sql/postgresql/ext/pgsql_http.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    cp *.so      $out/lib
> +    cp *.sql     $out/share/postgresql/extension
> +    cp *.control $out/share/postgresql/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Temporal Tables PostgreSQL Extension ";

Looks like description is copy-pasted from other expression, right?
