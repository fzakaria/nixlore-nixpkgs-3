From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgwrite: update to 1.4
Date: Thu, 23 Apr 2020 17:18:07 +0000
Message-ID: <85763.rc413979510@nixpkgs.nixlore.dev>
In-Reply-To: <85763@nixpkgs.nixlore.dev>
References: <85763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85763#discussion_r413979510
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6009,7 +6009,7 @@ in {
>  
>    sure = callPackage ../development/python-modules/sure { };
>  
> -  svgwrite = callPackage ../development/python-modules/svgwrite { };
> +  svgwrite = disabledIf (pythonAtLeast "3.8") (callPackage ../development/python-modules/svgwrite { });

this should be moved into `svgwrite/default.nix `.

see `disabled` parameter https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters
