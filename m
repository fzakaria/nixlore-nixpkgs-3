From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:26 +0000
Message-ID: <582923.rc4738729602@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720109742@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720109742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738729602
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114926.2ui7arSSgvzoJfMLV8w-BtT3gB_SfGQL-C7MF1Wk2uU@z>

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

Done, with `finalAttrs.src.tag`.
