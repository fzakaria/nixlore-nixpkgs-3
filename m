From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Fri, 17 Aug 2018 21:54:33 +0000
Message-ID: <45157.rc211041503@nixpkgs.nixlore.dev>
In-Reply-To: <45157.patch.0aa26ae76671@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.patch.0aa26ae76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r211041503
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -24,37 +26,44 @@ let
> [...]
>  
>    buildInputs = [ stdenv.cc.cc.lib ]
> -    ++ stdenv.lib.optionals (stdenv.isLinux) [ libaio ]
> -    ++ stdenv.lib.optional odbcSupport unixODBC;
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper unzip ];
> +    ++ optionals (stdenv.isLinux) [ libaio ]
> +    ++ optional odbcSupport unixODBC;
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper unzip ] ++ optional stdenv.isDarwin fixDarwinDylibNames;

you don't need `fixDarwinDylibNames` - `install_name_tool` should be available without it too.
