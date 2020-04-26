From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add initial support for arm64
Date: Sun, 26 Apr 2020 15:11:52 +0000
Message-ID: <86037.rc415332075@nixpkgs.nixlore.dev>
In-Reply-To: <86037.patch.3e98f667abb3@nixpkgs.nixlore.dev>
References: <86037@nixpkgs.nixlore.dev> <86037.patch.3e98f667abb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86037#discussion_r415332075
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/buildDotnet.nix b/pkgs/development/compilers/dotnet/buildDotnet.nix
> @@ -13,10 +13,14 @@ assert builtins.elem type [ "aspnetcore" "netcore" "sdk"];
>  , curl
>  }: 
>  let pname = if type == "aspnetcore" then "aspnetcore-runtime" else if type == "netcore" then "dotnet-runtime" else "dotnet-sdk";
> +    suffix = {
> +      x86_64-linux  = "x86";

Typo?

```suggestion
      x86_64-linux  = "x64";
```
