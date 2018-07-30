From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Mon, 30 Jul 2018 13:07:53 +0000
Message-ID: <44083.rc206125654@nixpkgs.nixlore.dev>
In-Reply-To: <44083.rc206123623@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.rc206123623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r206125654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -22,14 +22,18 @@ let
>  
>      makeFlags = [ "world" ];
>  
> +    preConfigure = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${libxml2.dev}/include/libxml2"

Instead of preConfigure, this can be exported in nix instead:

```nix
# needed for cross-compiling, since xml2-config is not compiled for the build platform
NIX_CFLAGS_COMPILE = [ "-I${libxml2.dev}/include/libxml2" ];
```
