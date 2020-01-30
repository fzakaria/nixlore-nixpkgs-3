From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Add Darwin support to dotnetCorePackages
Date: Thu, 30 Jan 2020 00:39:40 +0000
Message-ID: <78787.rc372707603@nixpkgs.nixlore.dev>
In-Reply-To: <78787.patch.f5a480d07f9e@nixpkgs.nixlore.dev>
References: <78787@nixpkgs.nixlore.dev> <78787.patch.f5a480d07f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78787#discussion_r372707603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/buildDotnet.nix b/pkgs/development/compilers/dotnet/buildDotnet.nix
> @@ -11,12 +11,17 @@ assert builtins.elem type [ "aspnetcore" "netcore" "sdk"];
>  , libuuid
>  , zlib
>  , curl
> -}: 
> +}:

```suggestion
}:

lib.assertMsg (lib.elem stdenv.system (lib.attrNames platformNames)) "${stdenv.system} is an unsupported platform";
```
