From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Thu, 25 May 2017 13:10:28 +0000
Message-ID: <26037.rc118481750@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118172605@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118172605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118481750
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

Oh I didn't realize you were commenting on the name that already existed. It's purely "from Darwin" only as I haven't generalized it yet, whereas the others are from Linux.

Eventually the build system shouldn't matter for most things, but not there yet.
