From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 17:57:35 +0000
Message-ID: <26037.rc118322993@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118172605@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118172605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118322993
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -89,101 +89,26 @@ in
> [...]
> -  darwinToArm = let
> -    crossSystem = {
> -      config = "arm-apple-darwin10";
> -      arch = "armv7-a";
> -      libc = "libSystem";
> -    };
> -  in mapTestOnCross crossSystem darwinCommon;
> +  darwinToArm = mapTestOnCross lib.systems.examples.iphone32 darwinCommon;

Errrrr you mean like do `lib.systems.examples` for all of these or something?
