From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 17:45:04 +0000
Message-ID: <44308.rc206971417@nixpkgs.nixlore.dev>
In-Reply-To: <44308.rc206956126@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev> <44308.rc206956126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#discussion_r206971417
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -52,7 +53,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "bin" "dev" "out" ]; # small man pages in $bin
>  
>    nativeBuildInputs =
> -    [ gtk-doc pkgconfig autoreconfHook intltool gobjectIntrospection ]
> +    [ gtk-doc pkgconfig autoreconfHook intltool buildPackages.gobjectIntrospection ]

Yeah that wasn't needed after all.
