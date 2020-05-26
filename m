From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: Fix buildInputs vs nativeBuildInputs
Date: Tue, 26 May 2020 23:07:00 +0000
Message-ID: <88979.rc430755297@nixpkgs.nixlore.dev>
In-Reply-To: <88979.rc430745696@nixpkgs.nixlore.dev>
References: <88979@nixpkgs.nixlore.dev> <88979.rc430745696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88979#discussion_r430755297
X-GitHub-Login: nagisa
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

Looks like it may be indeed a buggy meson file. I hacked around it a little to get configure to pass and during building it starts invoking executables from the target's gobject-introspection. I’ll take my bug upstream.
