From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:54:48 +0000
Message-ID: <607358.rc5057094788@nixpkgs.nixlore.dev>
In-Reply-To: <607358.rc5056977833@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.rc5056977833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057094788
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225205448.Qv3ftBADGjtVJqWyhdWH7OEf-V7Ufsz6KGvzKWw4ZoE@z>

> diff --git a/pkgs/by-name/an/any2nix-api/package.nix b/pkgs/by-name/an/any2nix-api/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) any2nix-api;
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +  meta = {
> +    description = "JSON-based API for translating from different formats to Nix.";

- Ok.
- There actually used to be changelogs. In #575331 you can see that I had changelogs set up. I read somewhere that Tangled didn't have changelogs for releases, but looking at https://tangled.org/tangled.org/core/tags/knot-v1.21.0 you can see that it actually uses Git tag messages for that. I need to update my setup.
- I recently decided to not separate things with newlines on Nix. I forgot to update these other files.
