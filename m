From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: use hostPlatform.system instead of builtins.currentSystem
Date: Sun, 11 Nov 2018 03:53:26 +0000
Message-ID: <50028.rc232473603@nixpkgs.nixlore.dev>
In-Reply-To: <50028.patch.0bc48db72c6e@nixpkgs.nixlore.dev>
References: <50028@nixpkgs.nixlore.dev> <50028.patch.0bc48db72c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50028#discussion_r232473603
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -75,8 +75,7 @@ with pkgs;
>  
>    nixosTests =
>      let
> -      # TODO(Ericson2314,ekleog): Check this will work correctly with cross-
> -      system = builtins.currentSystem;
> +      system = hostPlatform.system;

I think it should be stdenv.hostPlatform.system.
