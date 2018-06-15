From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Fri, 15 Jun 2018 01:01:31 +0000
Message-ID: <41901.rc195611967@nixpkgs.nixlore.dev>
In-Reply-To: <41901.rc194983481@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev> <41901.rc194983481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#discussion_r195611967
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlint/default.nix b/pkgs/development/tools/sqlint/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +bundlerApp {
> +  pname = "sqlint";
> +  gemdir = ./.;
> +  exes = [ "sqlint" ];
> +
> +  gemConfig = {
> +    pg_query = attrs: {
> +      NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

I tried the following in `preConfigure`, `postConfigure`, `preInstall`, etc., without success:

```
mkdir -p $out/lib/ruby/gems/2.4.0/gems/pg_query-0.13.5/ext/pg_query
cp ${libpgQuerySrc} $out/lib/ruby/gems/2.4.0/gems/pg_query-0.13.5/ext/pg_query/libpg_query.tar.gz
```
