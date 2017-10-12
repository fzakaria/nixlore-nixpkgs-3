From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: fix assorted xcbuild builds
Date: Thu, 12 Oct 2017 01:34:10 +0000
Message-ID: <30338.rc144176618@nixpkgs.nixlore.dev>
In-Reply-To: <30338.patch.e86991e1e81f@nixpkgs.nixlore.dev>
References: <30338@nixpkgs.nixlore.dev> <30338.patch.e86991e1e81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30338#discussion_r144176618
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -188,6 +188,22 @@ let
>        Type = "ProductType";
>        Name = "Dynamic Library";
>        PackageTypes = [ "com.apple.package-type.mach-o-dylib" ];
> +      DefaultBuildProperties = {

Without this it seems to try to compile my libutil dylib as an executable and complains about a missing `_main` symbol.
