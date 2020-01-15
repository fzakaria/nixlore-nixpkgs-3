From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Wed, 15 Jan 2020 08:11:14 +0000
Message-ID: <77642.rc366738809@nixpkgs.nixlore.dev>
In-Reply-To: <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r366738809
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5634,6 +5634,10 @@ in {
>  
>    xxhash = callPackage ../development/python-modules/xxhash { };
>  
> +  yoda = toPythonModule (pkgs.yoda.override {
> +    pythonPackages = self;

```suggestion
    inherit python;
```
