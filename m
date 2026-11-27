From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:42:58 +0000
Message-ID: <582923.rc4720107047@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.cc4276d44ea4@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.cc4276d44ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720107047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134258.ySSPgjERb50UrPi6Q_nOX1G6uCcbodmRXUeIIXQ-cc0@z>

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

```suggestion
  # The test suite needs a running hassette instance
```
And that is to hard to start?
