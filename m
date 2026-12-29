From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretls: drop
Date: Tue, 29 Dec 2026 02:53:11 +0000
Message-ID: <608741.rc5081320450@nixpkgs.nixlore.dev>
In-Reply-To: <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev> <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741#discussion_r5081320450
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
> @@ -19,22 +18,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # to discover the install location of the libressl(1) utility. exec_prefix
> +  # is the "out" output of libressl in our case (where the libraries are
>    # installed), so we need to fix this up.
>    postConfigure = ''
>      substituteInPlace config.mk --replace-fail \
> -      "$($PKG_CONFIG --variable exec_prefix openssl)" \
> -      "${lib.getBin openssl}"
> +      "$($PKG_CONFIG --variable exec_prefix libressl)" \

```suggestion
      "$($PKG_CONFIG --variable exec_prefix openssl)" \
```
libressl's pkg-config package name is still openssl
