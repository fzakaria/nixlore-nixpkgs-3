From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Wed, 25 Jul 2018 10:12:11 +0000
Message-ID: <44083.rc205054645@nixpkgs.nixlore.dev>
In-Reply-To: <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205054645
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libossp-uuid/default.nix b/pkgs/development/libraries/libossp-uuid/default.nix
> @@ -12,6 +12,12 @@ stdenv.mkDerivation {
>  
>    configureFlags = stdenv.lib.optional stdenv.isFreeBSD "--with-pic";
>  
> +  patches = [ ./shtool.patch ];
> +
> +  preConfigure = ''
> +  export ac_cv_va_copy=yes

I think conventionally in Nixpkgs, this sort of stuff is not exported but added to `configureFlags` instead.
