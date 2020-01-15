From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Wed, 15 Jan 2020 08:10:01 +0000
Message-ID: <77642.rc366738416@nixpkgs.nixlore.dev>
In-Reply-To: <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r366738416
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24497,7 +24497,9 @@ in
>  
>    thepeg = callPackage ../development/libraries/physics/thepeg { };
>  
> -  yoda = callPackage ../development/libraries/physics/yoda { };
> +  yoda = callPackage ../development/libraries/physics/yoda {
> +    pythonPackages = python2Packages;

python2 is EOL, please use python3Packages if possible
