From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 18:53:16 +0000
Message-ID: <54425.rc249551933@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.a2ca6ef26f31@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.a2ca6ef26f31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249551933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5581,6 +5581,20 @@ in
>  
>    srcml = callPackage ../applications/version-management/srcml { };
>  
> +  srhtPackages = callPackage ../applications/version-management/sr-ht {
> +    # https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249489825
> +    pythonPackages = python36Packages;

Better use `python36Packages` as argument in the expression and move the comment there.
