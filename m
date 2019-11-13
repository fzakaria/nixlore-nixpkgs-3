From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Wed, 13 Nov 2019 07:57:51 +0000
Message-ID: <73282.rc345611544@nixpkgs.nixlore.dev>
In-Reply-To: <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev> <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#discussion_r345611544
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pbis/default.nix b/pkgs/tools/security/pbis/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    cd release
> +    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem ${libxml2.dev}/include/libxml2 -Wno-error=format-overflow -Wno-error=array-bounds -Wno-error=pointer-sign -Wno-error=deprecated-declarations -Wno-error=unused-variable"
> +    configureFlags="
> +      --docdir=$prefix/share/doc
> +      --mandir=$prefix/share/doc/man
> +      --datadir=$prefix/share
> +      --lw-initdir=$prefix/etc/init.d
> +      $configureFlags"

why not add this to the other configureFlags?
