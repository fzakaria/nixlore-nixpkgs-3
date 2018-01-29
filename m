From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 11:16:36 +0000
Message-ID: <34379.rc164401164@nixpkgs.nixlore.dev>
In-Reply-To: <34379.patch.92f0defce61c@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev> <34379.patch.92f0defce61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164401164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -316,6 +316,8 @@ in {
>      callPackage = pkgs.callPackage;
>    };
>  
> +  pyprof2calltree = callPackage ../development/python-modules/pyprof2calltree { };

That's the wrong location. Applications belong into `all-packages.nix`. See https://nixos.org/nixpkgs/manual/#building-packages-and-applications. Also, your derivation should probably be put into `pkgs/tools/...`
