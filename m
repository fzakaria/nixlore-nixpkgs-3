From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 13:51:15 +0000
Message-ID: <75494.rc356608741@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356608741
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20666,6 +20666,8 @@ in
>  
>    polymake = callPackage ../applications/science/math/polymake { };
>  
> +  pop-gtk-theme = callPackage ../data/themes/pop-gtk { };

This file is already a bit messy, but further down there is `### DATA` section that contains the packages located under pkgs/data, such as themes.
So this line should rather be between `polytopes_db` and `posix_man_pages`
