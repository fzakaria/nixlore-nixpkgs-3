From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Mon, 25 Mar 2019 14:18:47 +0000
Message-ID: <56884.rc268662307@nixpkgs.nixlore.dev>
In-Reply-To: <56884.rc268391276@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev> <56884.rc268391276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#discussion_r268662307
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

> Ah, OK. So I should pin the old version for use in python 2?

Yes, please use the latest version with Python 2 support for that.

> Wait, only protobuf uses the disabled = ... syntax, everything else uses disabledIf - or am I missing something?

`grep -r "disabled =" pkgs/development/python-modules/` yields quite a lot of results.
