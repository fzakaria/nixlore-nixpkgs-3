From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Sun, 18 Feb 2018 16:18:13 +0000
Message-ID: <34872.rc168956768@nixpkgs.nixlore.dev>
In-Reply-To: <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev> <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#discussion_r168956768
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6943,6 +6943,8 @@ with pkgs;
>    };
>    purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
>  
> +  conda = callPackage ../development/interpreters/conda { };

I think we should actually move the expression to `pkgs/tools/package-management/`
