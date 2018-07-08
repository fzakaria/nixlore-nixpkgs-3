From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 14:10:41 +0000
Message-ID: <43219.rc200841905@nixpkgs.nixlore.dev>
In-Reply-To: <43219.patch.268cef24903f@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev> <43219.patch.268cef24903f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#discussion_r200841905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -615,7 +615,7 @@ with pkgs;
>  
>    dgsh = callPackage ../shells/dgsh { };
>  
> -  dkimpy = pythonPackages.dkimpy;
> +  dkimpy = with pythonPackages; toPythonApplication dkimpy;

:+1:
