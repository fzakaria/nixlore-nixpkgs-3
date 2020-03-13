From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35Packages.openyx: fix build
Date: Fri, 13 Mar 2020 22:30:46 +0000
Message-ID: <82512.rc392513986@nixpkgs.nixlore.dev>
In-Reply-To: <82512.patch.307e09f4a6ba@nixpkgs.nixlore.dev>
References: <82512@nixpkgs.nixlore.dev> <82512.patch.307e09f4a6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82512#discussion_r392513986
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4611,7 +4611,7 @@ in {
>  
>    offtrac = callPackage ../development/python-modules/offtrac { };
>  
> -  openpyxl = if isPy3k then
> +  openpyxl = if (pythonAtLeast "3.6") then

```suggestion
  openpyxl = if pythonAtLeast "3.6" then
```
