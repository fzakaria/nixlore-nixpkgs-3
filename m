From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Mon, 11 Mar 2019 12:09:34 +0000
Message-ID: <56839.rc264202763@nixpkgs.nixlore.dev>
In-Reply-To: <56839.patch.e878fd6f5f38@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev> <56839.patch.e878fd6f5f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#discussion_r264202763
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1311,7 +1311,7 @@ in {
>  
>    canmatrix = callPackage ../development/python-modules/canmatrix {};
>  
> -  cairocffi = callPackage ../development/python-modules/cairocffi {};
> +  inherit (callPackage ../development/python-modules/cairocffi {}) cairocffi cairocffi_0_9;

How about
```suggestion
  cairocffi = if isPy3k then
    (callPackage ../development/python-modules/cairocffi {}).cairocffi
  else
    (callPackage ../development/python-modules/cairocffi {}).cairocffi_0_9;
```
