From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: init at 2015-12-27
Date: Mon, 22 Jan 2018 23:06:44 +0000
Message-ID: <34169.rc163098177@nixpkgs.nixlore.dev>
In-Reply-To: <34169.patch.8e8a259df4db@nixpkgs.nixlore.dev>
References: <34169@nixpkgs.nixlore.dev> <34169.patch.8e8a259df4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34169#discussion_r163098177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18981,6 +18981,8 @@ with pkgs;
>  
>    ### SCIENCE/MATH
>  
> +  almonds = callPackage ../applications/science/math/almonds { };

Better use `pythonPackages.callPackage`. This way you won't need `pythonPackages` as an argument.
