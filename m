From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Fri, 24 Apr 2020 17:05:58 +0000
Message-ID: <85930.rc414728837@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r414728837
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10369,6 +10369,10 @@ in
>  
>    mdl = callPackage ../development/tools/misc/mdl { };
>  
> +  python-language-server = callPackage ../development/dotnet-modules/python-language-server {
> +    Nuget = dotnetPackages.Nuget;

```suggestion
    inherit (dotnetPackages) Nuget;
```
