From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [wip] Remove lib functions from all-packages.nix attrs
Date: Tue, 20 Nov 2018 00:53:13 +0000
Message-ID: <50776.rc234836396@nixpkgs.nixlore.dev>
In-Reply-To: <50776.patch.389977c6d4de@nixpkgs.nixlore.dev>
References: <50776@nixpkgs.nixlore.dev> <50776.patch.389977c6d4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50776#discussion_r234836396
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41,18 +49,6 @@ with pkgs;
>    # For convenience, allow callers to get the path to Nixpkgs.
>    path = ../..;
>  
> -
> -  ### Helper functions.
> -  inherit lib config;
> -
> -  inherit (lib) lowPrio hiPrio appendToName makeOverridable;

You cannot remove these from here as it could break out-of-tree code.
