From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqldiff: init at 3.33.0
Date: Thu, 19 Sep 2019 18:42:42 +0000
Message-ID: <69112.rc326327301@nixpkgs.nixlore.dev>
In-Reply-To: <69112.patch.1e136a97fb76@nixpkgs.nixlore.dev>
References: <69112@nixpkgs.nixlore.dev> <69112.patch.1e136a97fb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69112#discussion_r326327301
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13674,7 +13674,9 @@ in
>  
>    sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
>  
> -  sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/analyzer.nix { });
> +  sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/tools.nix { }).sqlite-analyzer;
> +
> +  sqldiff = lowPrio (callPackage ../development/libraries/sqlite/tools.nix { }).sqldiff;

```suggestion
  sqldiff = lowPrio (callPackage ../development/libraries/sqlite/tools.nix {
    inherit (darwin.apple_sdk.frameworks) Foundation;
  }).sqldiff;
```
