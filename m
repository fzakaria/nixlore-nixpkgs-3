From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa wayland: Fix/simplify cross
Date: Wed, 27 May 2020 20:16:57 +0000
Message-ID: <89036.rc431416842@nixpkgs.nixlore.dev>
In-Reply-To: <89036.rc431415817@nixpkgs.nixlore.dev>
References: <89036@nixpkgs.nixlore.dev> <89036.rc431415817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89036#discussion_r431416842
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -73,6 +73,12 @@ stdenv.mkDerivation {
>        })
>      ];
>  
> +  postPatch = ''
> +    substituteInPlace meson.build --replace \

Meson itself does, but for some reason this is using a generic find-program that doesn't know about the program it's looking for.
