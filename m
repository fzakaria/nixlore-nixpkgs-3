From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgwrite: update to 1.4
Date: Fri, 24 Apr 2020 02:55:05 +0000
Message-ID: <85763.rc414254871@nixpkgs.nixlore.dev>
In-Reply-To: <85763.rc413979510@nixpkgs.nixlore.dev>
References: <85763@nixpkgs.nixlore.dev> <85763.rc413979510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85763#discussion_r414254871
X-GitHub-Login: sbourdeauducq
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

Okay, but why are many other packages in nixpkgs using ``disabledIf`` in the same way that I did?
