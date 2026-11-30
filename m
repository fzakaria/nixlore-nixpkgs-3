From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:19 +0000
Message-ID: <582923.rc4738728445@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720103928@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720103928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738728445
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114919.1bruIK4Ml3onRyX96gtUtFN1PbQ6AVH1N-_hjfob95U@z>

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

Using `ignoreVersionRequirement = [ "hassette-client" ]` now.
