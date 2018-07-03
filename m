From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: Add support to build without QT
Date: Tue, 03 Jul 2018 15:12:41 +0000
Message-ID: <42876.rc199844989@nixpkgs.nixlore.dev>
In-Reply-To: <42876@nixpkgs.nixlore.dev>
References: <42876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42876#discussion_r199844989
X-GitHub-Login: infinisil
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

Why not just use `withGui ? true` in the arguments?
