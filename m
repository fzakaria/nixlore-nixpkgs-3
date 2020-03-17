From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyexiv2: 0.3.2 -> 2.1.0
Date: Tue, 17 Mar 2020 23:50:24 +0000
Message-ID: <82771.rc394034849@nixpkgs.nixlore.dev>
In-Reply-To: <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
References: <82771@nixpkgs.nixlore.dev> <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82771#discussion_r394034849
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1114,7 +1114,7 @@ in {
>  
>    pydy = callPackage ../development/python-modules/pydy { };
>  
> -  pyexiv2 = disabledIf isPy3k (toPythonModule (callPackage ../development/python-modules/pyexiv2 {}));
> +  pyexiv2 = disabledIf isPy27 (toPythonModule (callPackage ../development/python-modules/pyexiv2 {}));

and move disabled logic into expression

toPythonModule isn't needed when using `buildPythonPackage`
```suggestion
  pyexiv2 = callPackage ../development/python-modules/pyexiv2 {};
```
