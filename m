From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Sat, 18 Aug 2018 09:13:38 +0000
Message-ID: <45157.rc211069844@nixpkgs.nixlore.dev>
In-Reply-To: <45157.patch.0aa26ae76671@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.patch.0aa26ae76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r211069844
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -42,7 +42,9 @@ in stdenv.mkDerivation rec {
>    buildInputs = [ stdenv.cc.cc.lib ]
>      ++ optionals (stdenv.isLinux) [ libaio ]
>      ++ optional odbcSupport unixODBC;
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper unzip ] ++ optional stdenv.isDarwin fixDarwinDylibNames;
> +
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper unzip ]

Cosmetics: We can put the `autoPatchelfHook` into a `optional stdenv.isLinux` too.
