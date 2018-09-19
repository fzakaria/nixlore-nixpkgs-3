From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: allow sasl_bind=yes in the LDAP driver.
Date: Wed, 19 Sep 2018 14:19:23 +0000
Message-ID: <46859.rc218822677@nixpkgs.nixlore.dev>
In-Reply-To: <46859.rc218822146@nixpkgs.nixlore.dev>
References: <46859@nixpkgs.nixlore.dev> <46859.rc218822146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46859#discussion_r218822677
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -67,7 +69,8 @@ stdenv.mkDerivation rec {
>      ++ lib.optional (stdenv.isDarwin) "--enable-static"
>      ++ lib.optional withMySQL "--with-mysql"
>      ++ lib.optional withPgSQL "--with-pgsql"
> -    ++ lib.optional withSQLite "--with-sqlite";
> +    ++ lib.optional withSQLite "--with-sqlite"
> +    ++ lib.optional enableSASL "CFLAGS=-I${cyrus_sasl.dev}/include/sasl";

```console
$ nix-shell -p cyrus_sasl --command 'echo $NIX_CFLAGS_COMPILE | grep sasl'
-isystem /nix/store/80rpfirmjs2zbckhk9srv6432jbzrpms-cyrus-sasl-2.1.26-dev/include -isystem /nix/store/80rpfirmjs2zbckhk9srv6432jbzrpms-cyrus-sasl-2.1.26-dev/include
```
