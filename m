From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] dotnetCorePackages updates and add missing netcore versions
Date: Sun, 19 Jan 2020 02:46:33 +0000
Message-ID: <77961.rc368261325@nixpkgs.nixlore.dev>
In-Reply-To: <77961.patch.fefce7926469@nixpkgs.nixlore.dev>
References: <77961@nixpkgs.nixlore.dev> <77961.patch.fefce7926469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77961#discussion_r368261325
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -215,7 +215,11 @@ in
>  
>    dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_2_2;
> +  dotnet-sdk = dotnetCorePackages.sdk_2_1;

:thinking: Some packages might require .NET Core 3.1 while others might still use 2.1. Should we expose those to the top level directly with a version suffix to avoid confusion?
