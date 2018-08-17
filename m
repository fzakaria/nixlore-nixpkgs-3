From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Fri, 17 Aug 2018 21:53:38 +0000
Message-ID: <45157.rc211041375@nixpkgs.nixlore.dev>
In-Reply-To: <45157.rc210748568@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.rc210748568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r211041375
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -24,37 +26,44 @@ let
> [...]
>  
>    installPhase = ''
>      mkdir -p "$out/"{bin,include,lib,"share/java","share/${name}/demo/"}
> -
>      install -Dm755 {sqlplus,adrci,genezi} $out/bin
> +    ${optionalString stdenv.isDarwin ''
> +      for exe in "$out/bin/"* ; do
> +        install_name_tool -add_rpath "$out/lib" "$exe"

I think it's fine adding `$out/lib` to the rpath of all binaries - we do similar things in other places in Nixpkgs as well.
