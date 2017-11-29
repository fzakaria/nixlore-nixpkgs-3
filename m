From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: init at 2.3.3
Date: Wed, 29 Nov 2017 09:53:08 +0000
Message-ID: <32157.rc153738059@nixpkgs.nixlore.dev>
In-Reply-To: <32157.patch.131f48d0b1a0@nixpkgs.nixlore.dev>
References: <32157@nixpkgs.nixlore.dev> <32157.patch.131f48d0b1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32157#discussion_r153738059
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7779,6 +7779,8 @@ with pkgs;
>  
>    yodl = callPackage ../development/tools/misc/yodl { };
>  
> +  yq = callPackage ../development/tools/yq { };

Please use `python3Packages.callPackage` and take `buildPythonApplication` and `pyyaml` as arguments to the function instead.
