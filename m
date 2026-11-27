From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:42:39 +0000
Message-ID: <582923.rc4720103928@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720103928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134239.tiIXtZAv2FNY1KZEXwuKLcw2smPSdT9l1iR33wxG1SE@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  # Match on the package name, not the pinned version: the pin moves with every
> +  # upstream release, and this has to keep working when the package is bumped.
> +  postPatch = ''
> +    substituteInPlace custom_components/hassette/manifest.json \
> +      --replace-fail '"hassette-client==' '"hassette-client>='
> +  '';

buildHomeAssistantComponent has a helper to relax this. please use that
