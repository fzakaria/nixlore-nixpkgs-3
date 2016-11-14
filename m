From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: init 2.2
Date: Mon, 14 Nov 2016 10:20:33 +0000
Message-ID: <20408.rc87771731@nixpkgs.nixlore.dev>
In-Reply-To: <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
References: <20408@nixpkgs.nixlore.dev> <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20408#discussion_r87771731
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -281,6 +281,8 @@ in
>    nixBufferBuilders = import ../build-support/emacs/buffer.nix { inherit (pkgs) lib writeText; inherit (emacsPackagesNg) inherit-local; };
>  
>    pathsFromGraph = ../build-support/kernel/paths-from-graph.pl;
> +  
> +  singularityTools = callPackage ../build-support/singularity { };

`singularity-tools` is preferred spelling. (We're moving from camelCase to this-one for package names.)
