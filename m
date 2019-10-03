From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix loading dylibs through gobject on darwin
Date: Thu, 03 Oct 2019 13:42:52 +0000
Message-ID: <70304.rc331045559@nixpkgs.nixlore.dev>
In-Reply-To: <70304.patch.259556da8aba@nixpkgs.nixlore.dev>
References: <70304@nixpkgs.nixlore.dev> <70304.patch.259556da8aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70304#discussion_r331045559
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -56,6 +56,12 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = optional stdenv.isDarwin ./darwin-compilation.patch
> +    ++ optional stdenv.isDarwin (fetchpatch {

Can we make the above patch use `optionals` so this patch can be in a list instead of another `optional`?
