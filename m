From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 10:11:18 +0000
Message-ID: <21150.rc92784523@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92784523
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -39,7 +41,11 @@ stdenv.mkDerivation {
>        --without-semanage
>        --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
>        --with-ldb-lib-dir=$out/modules/ldb
> -      --with-nscd=${glibc.bin}/sbin/nscd
> +      ${lib.optionalString (nscdConfig != null) ''
> +        --with-nscd=${glibc.bin}/sbin/nscd
> +        --with-nscd-conf=${nscdConfig}

Ugh, why does it need nscd config? We can symlink it into `/etc` to make it accessible. Otherwise people need to rebuild SSSD each time they change config, which is not nice.

EDIT: but maybe we can just point it to non-existent config? I'm not sure why would it need one.
