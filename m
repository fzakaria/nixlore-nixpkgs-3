From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Fri, 15 Jun 2018 00:54:06 +0000
Message-ID: <41901.rc195611215@nixpkgs.nixlore.dev>
In-Reply-To: <41901.rc194983481@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev> <41901.rc194983481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#discussion_r195611215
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

Getting the `libpg_query` tarball is easy enough:

```
libpgQuerySrc = fetchurl {
  url = https://codeload.github.com/lfittl/libpg_query/tar.gz/10-1.0.1;
  sha256 = "0m5jv134hgw2vcfkqlnw80fr3wmrdvgrvk1ndcx9s44bzi5nsp47";
};
```

But I can't seem to copy it to the path corresponding to [`"#{workdir}/libpg_query.tar.gz"`](https://github.com/lfittl/pg_query/blob/de2c9d1f61d7be1d2ba8be24bc495221cbc626a1/ext/pg_query/extconf.rb#L13) before the build starts.
