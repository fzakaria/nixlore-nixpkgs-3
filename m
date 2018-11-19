From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:50:05 +0000
Message-ID: <48423.rc234824969@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234824969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      maintainers = with maintainers; [ chaduffy ];
> +      longDescription = "Best-Effort Extent-Same: bees finds not just identical files, but also identical extents within files that differ";
> +    };
> +  };
> +
> +in
> +
> +pkgs.runCommand "bees-service-${version}" {

Better to take `runCommand` as an argument up top. `pkgs` in the arguments is discouraged.
