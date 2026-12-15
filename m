From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isaacsim: init at 6.2.0
Date: Tue, 15 Dec 2026 16:07:27 +0000
Message-ID: <602107.rc4932556525@nixpkgs.nixlore.dev>
In-Reply-To: <602107.patch.1a06787c8380@nixpkgs.nixlore.dev>
References: <602107@nixpkgs.nixlore.dev> <602107.patch.1a06787c8380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602107#discussion_r4932556525
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isaacsim/package.nix b/pkgs/by-name/is/isaacsim/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +
> +  # NVIDIA does not publish the source of the Kit SDK nor of the ~500 Omniverse extensions the
> +  # build pulls from their registry, so building https://github.com/isaac-sim/IsaacSim would only
> +  # rebuild the Isaac-specific layer on top of the same prebuilt binaries.
> +  src = fetchurl {
> +    url = "https://downloads.isaacsim.nvidia.com/isaac-sim-standalone-${finalAttrs.version}-linux-x86_64.zip";
> +    hash = "sha256-qsT5Bl821W9WplI5MXEPrT6pw+XusGe3gfpTCY/PGfI=";
> +  };

Are we allowed to redistribute these binary blobs? Does their license allow this? If not, we might have to use `requireFile`.
