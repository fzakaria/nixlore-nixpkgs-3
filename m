From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Sat, 28 Jul 2018 23:46:25 +0000
Message-ID: <44083.rc205956718@nixpkgs.nixlore.dev>
In-Reply-To: <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205956718
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -22,14 +22,18 @@ let
>  
>      makeFlags = [ "world" ];
>  
> +    preConfigure = ''
> +    export CFLAGS="$CFLAGS -I${libxml2.dev}/include/libxml2"

I think we usually prefer to do this like:

```
NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";
```

Mostly this is because not all build systems recognize CFLAGS.
