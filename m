From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: Fix buildInputs vs nativeBuildInputs
Date: Tue, 26 May 2020 22:38:20 +0000
Message-ID: <88979.rc430745696@nixpkgs.nixlore.dev>
In-Reply-To: <88979.patch.d68061a5d782@nixpkgs.nixlore.dev>
References: <88979@nixpkgs.nixlore.dev> <88979.patch.d68061a5d782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88979#discussion_r430745696
X-GitHub-Login: jtojnar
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

That does not look right to me. `gobject-introspection` is used during build for generating the GIR and `glib` is probably used for `glib-mkenums` or something else during the build (it was specifically added in ebdd6448369f015e3050f2253239a29f1f8a6f62).
