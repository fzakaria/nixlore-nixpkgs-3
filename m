From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Tue, 03 Apr 2018 08:32:13 +0000
Message-ID: <34296.rc178748763@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.6d09fbfcf4a7@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.6d09fbfcf4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r178748763
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9444,6 +9444,11 @@ with pkgs;
>      stdenv = llvmPackages_4.stdenv;
>    };
>  
> +  isso = callPackage ../servers/isso {
> +    inherit (python2Packages)
> +    buildPythonApplication fetchPypi misaka werkzeug ipaddr configparser html5lib_0_9999999;

Did you read https://github.com/NixOS/nixpkgs/pull/34296#discussion_r170122022?
