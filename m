From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [wip] Remove lib functions from all-packages.nix attrs
Date: Fri, 23 Nov 2018 16:01:38 +0000
Message-ID: <50776.rc235980760@nixpkgs.nixlore.dev>
In-Reply-To: <50776.rc234836396@nixpkgs.nixlore.dev>
References: <50776@nixpkgs.nixlore.dev> <50776.rc234836396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50776#discussion_r235980760
X-GitHub-Login: Mic92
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

Mhm. The problem is that every change in nixpkgs can break out-of-tree code.
The question is, how much breakage would be acceptable.
