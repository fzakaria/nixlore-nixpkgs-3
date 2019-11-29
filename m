From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Fri, 29 Nov 2019 18:00:10 +0000
Message-ID: <74656.rc352218332@nixpkgs.nixlore.dev>
In-Reply-To: <74656.patch.b60d5692bf44@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev> <74656.patch.b60d5692bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#discussion_r352218332
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -47,14 +35,12 @@ stdenv.mkDerivation rec {
> [...]
>      pixman
>      glib
>      nss
> -    gtk3
> -  ]
> -  ++ stdenv.lib.optional thinkpad openssl
> -  ;
> +    gobject-introspection

this should be in `nativeBuildInputs`.
