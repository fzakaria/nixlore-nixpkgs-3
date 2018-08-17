From: "mikemckibben" <mikemckibben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Fri, 17 Aug 2018 23:10:01 +0000
Message-ID: <45157.rc211051276@nixpkgs.nixlore.dev>
In-Reply-To: <45157.rc211041739@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.rc211041739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r211051276
X-GitHub-Login: mikemckibben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -24,37 +26,44 @@ let
> [...]
>      install -Dm644 sdk/include/* $out/include
>      install -Dm644 sdk/demo/* $out/share/${name}/demo
>  
>      # PECL::oci8 will not build without this
> -    ln -s $out/lib/libclntsh.so.12.1 $out/lib/libclntsh.so
> +    if [ \! -e "$out/lib/libclntsh${extLib}" ]; then
> +      ln -s $out/lib/libclntsh${extLib}.12.1 $out/lib/libclntsh${extLib}
> +    fi

sure, I'll remove the test. I must have had a weird store state locally, as during testing I ran into a link already exists error.
