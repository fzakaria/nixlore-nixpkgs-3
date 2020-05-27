From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: Fix buildInputs vs nativeBuildInputs
Date: Wed, 27 May 2020 01:56:12 +0000
Message-ID: <88979.rc430815098@nixpkgs.nixlore.dev>
In-Reply-To: <88979.rc430745696@nixpkgs.nixlore.dev>
References: <88979@nixpkgs.nixlore.dev> <88979.rc430745696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88979#discussion_r430815098
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -17,9 +17,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +  buildInputs = [
> +    gobject-introspection
> +    glib

Add a `depsBuildBuild = [ pkg-config ];` (or `pkgsBuildBuild.pkg-config` without splicing) to be able to resolve native pkg-config deps.
