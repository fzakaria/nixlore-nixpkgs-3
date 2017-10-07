From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-plat: 20170917 -> 20171005 and renamed to materia-theme
Date: Sat, 07 Oct 2017 11:47:57 +0000
Message-ID: <30175.rc143329064@nixpkgs.nixlore.dev>
In-Reply-To: <30175.rc143327072@nixpkgs.nixlore.dev>
References: <30175@nixpkgs.nixlore.dev> <30175.rc143327072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30175#discussion_r143329064
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19078,6 +19076,8 @@ with pkgs;
>  
>    martyr = callPackage ../development/libraries/martyr { };
>  
> +  materia-theme = callPackage ../misc/themes/materia-theme { };

Probably no package depends on Flat-Plat. So the renaming would not have effect in other packages. I think the aliases is not worth in this case. Users of Flat-Plat would rename it in the configuration. Maybe a comment in file `all-packages.nix` or a mention of the old name in the description of the new package would help users.
