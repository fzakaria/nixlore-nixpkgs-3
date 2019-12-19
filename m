From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Fix build on Darwin
Date: Thu, 19 Dec 2019 15:11:45 +0000
Message-ID: <75785.rc359910105@nixpkgs.nixlore.dev>
In-Reply-To: <75785.rc358522956@nixpkgs.nixlore.dev>
References: <75785@nixpkgs.nixlore.dev> <75785.rc358522956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75785#discussion_r359910105
X-GitHub-Login: eraserhd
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

Split this into a separate PR and used this.  Thanks!
