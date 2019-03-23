From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Sat, 23 Mar 2019 11:19:23 +0000
Message-ID: <56884.rc268391313@nixpkgs.nixlore.dev>
In-Reply-To: <56884.rc268391276@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev> <56884.rc268391276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#discussion_r268391313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2893,7 +2893,7 @@ in {
>  
>    iso8601 = callPackage ../development/python-modules/iso8601 { };
>  
> -  isort = callPackage ../development/python-modules/isort {};
> +  isort = disabledIf (!isPy3k) (callPackage ../development/python-modules/isort {});

Actually, I don't see any hint at isort only supporting Python 3. Do you?
