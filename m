From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: Add support to build without QT
Date: Wed, 04 Jul 2018 20:18:22 +0000
Message-ID: <42876.rc200196875@nixpkgs.nixlore.dev>
In-Reply-To: <42876.rc199844989@nixpkgs.nixlore.dev>
References: <42876@nixpkgs.nixlore.dev> <42876.rc199844989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42876#discussion_r200196875
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4778,7 +4778,7 @@ with pkgs;
>  
>    recutils = callPackage ../tools/misc/recutils { };
>  
> -  recoll = callPackage ../applications/search/recoll { };
> +  recoll = callPackage ../applications/search/recoll { withGui = true; };

no special reason, reading other examples in all-packages.nix gave me the impression it was the preferred  way. I can change is you prefer it
