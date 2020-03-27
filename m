From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 27 Mar 2020 20:56:26 +0000
Message-ID: <55797.rc399533568@nixpkgs.nixlore.dev>
In-Reply-To: <55797.patch.2ebe61731d7d@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.patch.2ebe61731d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r399533568
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4691,7 +4693,7 @@ in
>      '';
>    });
>  
> -  pamtester = callPackage ../tools/security/pamtester { };
> +  pantable = python3Packages.callPackage ../tools/text/pantable { };

python packages should usually be in pkgs/top-level/python-packages.nix. Not sure why this package should be at top-level.
