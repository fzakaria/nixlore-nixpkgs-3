From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 19:44:08 +0000
Message-ID: <26037.rc118346838@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118172605@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118172605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118346838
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

It's just "darwinToArm" is a little weird compared to the others below. I guess if this is impure you're trying to say it only works on Darwin systems? I guess you're just keeping with the old naming so should be fine.
