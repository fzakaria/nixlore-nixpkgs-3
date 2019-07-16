From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:37:43 +0000
Message-ID: <64309.rc304035051@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.1688dc72e5ce@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.1688dc72e5ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304035051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17191,6 +17193,12 @@ in
>  
>    cligh = python3Packages.callPackage ../development/tools/github/cligh {};
>  
> +  clight = callPackage ../applications/misc/clight { };
> +
> +  clightd = callPackage ../applications/misc/clight/clightd.nix {
> +    inherit (xorg) libXext libXdmcp libXrandr libpthreadstubs;

Xorg packages are available in the argument list by default, so you can remove this line completely and it will still work.
