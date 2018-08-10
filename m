From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 04:11:25 +0000
Message-ID: <44621.rc209140472@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc209024906@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc209024906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209140472
X-GitHub-Login: dezgeg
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

At least `gettextize` definitely belongs to `dev`. So that's something to fix at some point.

Yes, no longer need for staging if this glib change is dropped.
