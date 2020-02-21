From: "jamesottaway" <jamesottaway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Add Darwin support to dotnetCorePackages
Date: Fri, 21 Feb 2020 13:27:04 +0000
Message-ID: <78787.rc382579795@nixpkgs.nixlore.dev>
In-Reply-To: <78787.rc372706742@nixpkgs.nixlore.dev>
References: <78787@nixpkgs.nixlore.dev> <78787.rc372706742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78787#discussion_r382579795
X-GitHub-Login: jamesottaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/buildDotnet.nix b/pkgs/development/compilers/dotnet/buildDotnet.nix
> @@ -11,12 +11,17 @@ assert builtins.elem type [ "aspnetcore" "netcore" "sdk"];
> [...]
> -}: 
> +}:
>  let pname = if type == "aspnetcore" then "aspnetcore-runtime" else if type == "netcore" then "dotnet-runtime" else "dotnet-sdk";
> +    platformNames = {
> +      "x86_64-darwin" = "osx";
> +      "x86_64-linux" = "linux";
> +    };
> +    platform = builtins.getAttr stdenv.system platformNames;

As an alternative, would it make sense to take `platform` as an argument here, meaning that the invocation over in `pkgs/development/compilers/dotnet/default.nix` includes the platform and platform-specific SHA together? I found it a little confusing that the invocation passes a SHA based on `if stdenv.isLinux` and relies on this function to identify the platform separately.
