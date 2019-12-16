From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Fix build on Darwin
Date: Mon, 16 Dec 2019 23:36:39 +0000
Message-ID: <75785.rc358522956@nixpkgs.nixlore.dev>
In-Reply-To: <75785@nixpkgs.nixlore.dev>
References: <75785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75785#discussion_r358522956
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -31,10 +31,12 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  postInstall = ''
> +  postInstall = let
> +    dllext = if stdenv.isDarwin then "dylib" else "so";

you can use `stdenv.hostPlatform.extensions.sharedLibrary` here
