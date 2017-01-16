From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: 2.3 -> 2.8
Date: Mon, 16 Jan 2017 21:01:34 +0000
Message-ID: <21909.rc96304281@nixpkgs.nixlore.dev>
In-Reply-To: <21909.rc96149003@nixpkgs.nixlore.dev>
References: <21909@nixpkgs.nixlore.dev> <21909.rc96149003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21909#discussion_r96304281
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

The exact method will depend on the build system used by the package in question. In this case, it seems like we needed to work around an issue with the flags we were already passing in a very rtags-specific environment variable.
