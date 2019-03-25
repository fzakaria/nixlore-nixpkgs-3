From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Mon, 25 Mar 2019 13:16:29 +0000
Message-ID: <56884.rc268633829@nixpkgs.nixlore.dev>
In-Reply-To: <56884.rc268391276@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev> <56884.rc268391276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#discussion_r268633829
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

The latter is only there because it has been for some time. It should no longer be used.

The reason that we cannot simply drop Python 2 support is that there is quite a number of packages that depend on isort or pytest-isort. What you could do is use
```
isort = if isPy3k then
  callPackage ... { }
else
   callPackage ... { };
```
