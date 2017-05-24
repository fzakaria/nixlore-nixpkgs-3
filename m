From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 06:37:32 +0000
Message-ID: <26037.rc118172605@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118172605
X-GitHub-Login: matthewbauer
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

Naming here could get confusing. Maybe have an alias for ```crossiphone32```, ```crossIphone64```?
