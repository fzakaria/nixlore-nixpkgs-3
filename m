From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: Fix buildInputs vs nativeBuildInputs
Date: Tue, 26 May 2020 23:16:14 +0000
Message-ID: <88979.rc430758268@nixpkgs.nixlore.dev>
In-Reply-To: <88979.rc430745696@nixpkgs.nixlore.dev>
References: <88979@nixpkgs.nixlore.dev> <88979.rc430745696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88979#discussion_r430758268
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

https://github.com/mesonbuild/meson/blob/14a0f18d2a177d53e8175741bdb9de093241e4a4/mesonbuild/modules/gnome.py#L68-L75 looks reasonable. Maybe something to do with the recent pkg-config cross changes?
