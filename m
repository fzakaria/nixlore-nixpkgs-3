From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: init at 0.5.0
Date: Tue, 17 Dec 2019 17:17:41 +0000
Message-ID: <75814.rc358922166@nixpkgs.nixlore.dev>
In-Reply-To: <75814.patch.a866b610acba@nixpkgs.nixlore.dev>
References: <75814@nixpkgs.nixlore.dev> <75814.patch.a866b610acba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75814#discussion_r358922166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8102,6 +8102,8 @@ in
>  
>    gforth = callPackage ../development/compilers/gforth {};
>  
> +  gleam = callPackage ../development/compilers/gleam { };

```suggestion
  gleam = callPackage ../development/compilers/gleam { 
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
