From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:23 +0000
Message-ID: <582923.rc4738729125@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720107047@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720107047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738729125
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114923.aQziYZdsaEULpLkijwmmb8mDatRkwWYFdA41f5rth2o@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace custom_components/hassette/manifest.json \
> +      --replace-fail '"hassette-client==' '"hassette-client>='
> +  '';
> +
> +  dependencies = [ hassette-client ];
> +
> +  # The test suite needs a running hassette instance next to
> +  # pytest-homeassistant-custom-component.

The tests don't need a server — they mock `HassetteClient`. The blocker is the harness: 0.9.0 moved to `pytest-homeassistant` (home-assistant/core, pinned to HA 2026.11.3), which nixpkgs doesn't carry. `doCheck = false` now says exactly that; I can package the harness separately if you want the suite on.
