From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:43:15 +0000
Message-ID: <582923.rc4720109742@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720109742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134315._Rat0cyfni6zfkNd5SBFa4CUMiL8y3DvMX0npbdz7OE@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [ hassette-client ];
> +
> +  # The test suite needs a running hassette instance next to
> +  # pytest-homeassistant-custom-component.
> +  doCheck = false;
> +
> +  meta = {
> +    changelog = "https://github.com/NodeJSmith/hass-hassette/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/NodeJSmith/hass-hassette/releases/tag/${finalAttrs.src.tag}";
```
