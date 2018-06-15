From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Fri, 15 Jun 2018 22:05:02 +0000
Message-ID: <41901.rc195872514@nixpkgs.nixlore.dev>
In-Reply-To: <41901.patch.5fb615d99003@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev> <41901.patch.5fb615d99003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#discussion_r195872514
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlint/default.nix b/pkgs/development/tools/sqlint/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  exes = [ "sqlint" ];
> +
> +  gemConfig = {
> +    pg_query = attrs: {
> +      #patches = [./dir.patch];
> +      postConfigure = ''
> +        mkdir -p $out/${attrs.ruby.gemPath}/gems/pg_query-${pgQueryVersion}/ext/pg_query
> +        cp ${libpgQuerySrc} $out/${attrs.ruby.gemPath}/gems/pg_query-${pgQueryVersion}/ext/pg_query/libpg_query.tar.gz

libpg_query.tar.gz should be in place [here](https://github.com/lfittl/pg_query/blob/de2c9d1f61d7be1d2ba8be24bc495221cbc626a1/ext/pg_query/extconf.rb#L13) for the install phase, but it's not.
