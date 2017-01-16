From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: 2.3 -> 2.8
Date: Mon, 16 Jan 2017 19:23:26 +0000
Message-ID: <21909.rc96291783@nixpkgs.nixlore.dev>
In-Reply-To: <21909.rc96149003@nixpkgs.nixlore.dev>
References: <21909@nixpkgs.nixlore.dev> <21909.rc96149003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21909#discussion_r96291783
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -16,11 +16,13 @@ stdenv.mkDerivation rec {
>             MACOSX_DEPLOYMENT_TARGET="10.9"
>    '';
>  
> +  NIX_CFLAGS_COMPILE = "-fexceptions";

I'm not sure what "according to the build process" means. There's multiple issues here: `-fexceptions` is enabled by default, overriding `NIX_CFLAGS_COMPILE` is the wrong way to specify cflags, and package configures scripts are in general responsible for choosing their compilation options themselves--it's unlikely that NixOS-specific customizations are needed outside of extending search paths.
