From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.8.3 -> 0.8.7
Date: Fri, 19 Jul 2019 18:33:19 +0000
Message-ID: <64186.rc305476949@nixpkgs.nixlore.dev>
In-Reply-To: <64186.rc303029389@nixpkgs.nixlore.dev>
References: <64186@nixpkgs.nixlore.dev> <64186.rc303029389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64186#discussion_r305476949
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16583,7 +16583,9 @@ in
>  
>    plano-theme = callPackage ../data/themes/plano { };
>  
> -  plata-theme = callPackage ../data/themes/plata {};
> +  plata-theme = callPackage ../data/themes/plata {
> +    inherit (mate) marco;

As `mate` isn't really a derivation but a package scope, I prefer to keep this as-is to make it easier to override the `marco` dependency if needed.
