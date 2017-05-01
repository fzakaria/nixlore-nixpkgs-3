From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagej: init at 150
Date: Mon, 01 May 2017 16:28:01 +0000
Message-ID: <25249.rc114149969@nixpkgs.nixlore.dev>
In-Reply-To: <25249.patch.6b0a9001708e@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev> <25249.patch.6b0a9001708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249#discussion_r114149969
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14197,6 +14197,8 @@ with pkgs;
>      inherit (perlPackages.override { pkgs = pkgs // { imagemagick = imagemagickBig;}; }) PerlMagick;
>    };
>  
> +  imagej = callPackage ../applications/graphics/imagej { };

Note that `imagej` here will refer to a set unlike most other toplevel bindings.  The evaluator also will normally not recurse into sets, unless instructed to with `recurseIntoAttrs`. What is the motivation for returning a set to begin with?
