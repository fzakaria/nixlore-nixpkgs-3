From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Thu, 09 Aug 2018 18:09:22 +0000
Message-ID: <44621.rc209027854@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc209024906@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc209024906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209027854
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -69,9 +69,11 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libelf setupHook pcre ]
>      ++ optionals stdenv.isLinux [ utillinuxMinimal ]; # for libmount
>  
> -  nativeBuildInputs = [ pkgconfig perl python gettext ];
> +  nativeBuildInputs = [ pkgconfig perl python ];
>  
> -  propagatedBuildInputs = [ zlib libffi gettext libiconv ];
> +  propagatedNativeBuildInputs = [ gettext ];

gettext is both a lib used at runtime and a binary used to process source code, IIRC. So you need the native one for the binary. Not really sure what the deal with propagation is... Is there a test I can use to confirm how propagation of this dep ought to behave?
