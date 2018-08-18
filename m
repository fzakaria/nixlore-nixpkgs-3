From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Sat, 18 Aug 2018 09:01:05 +0000
Message-ID: <45157.rc211069539@nixpkgs.nixlore.dev>
In-Reply-To: <45157.rc211041503@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.rc211041503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r211069539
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

@LnL7 it already worked, as it's (only?) consumer, odpic, loads it via dlopen and we add rpaths in postFixup - but no reason not to set the install names absolute :-)
