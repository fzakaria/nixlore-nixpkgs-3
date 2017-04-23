From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sun, 23 Apr 2017 17:52:06 +0000
Message-ID: <25099.rc112840441@nixpkgs.nixlore.dev>
In-Reply-To: <25099.rc112813561@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.rc112813561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112840441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -87,6 +94,8 @@ let
>    stdenvBootstappingAndPlatforms = self: super: {
>      buildPackages = (if buildPackages == null then self else buildPackages)
>        // { recurseForDerivations = false; };
> +    __targetPackages = (if __targetPackages == null then self else __targetPackages)

https://github.com/NixOS/nixpkgs/pull/25099/files#diff-69df24a05ec3d577cb638113e9837ae1R52 is a somewhat poorly-worded explanation of that.
