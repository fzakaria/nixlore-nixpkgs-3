From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 02 Dec 2026 10:40:35 +0000
Message-ID: <582923.rc4768274365@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4758482697@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4758482697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4768274365
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202104035.4W84EL7qGP1CQGxcz_Vt31gxskgdZ7n3NKEkV72OwQo@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # The manifest pins the client release the integration was built against, but
> +  # the server and this integration release independently.
> +  ignoreVersionRequirement = [ "hassette-client" ];
> +
> +  # The suite mocks the client, so it needs no running server, but it does need
> +  # `pytest-homeassistant` (the harness upstream moved to), which nixpkgs does
> +  # not carry yet.
> +  doCheck = false;

Used it: the suite runs against the in-tree `pytest-homeassistant` — 270 passed, 99.5 % coverage, `tests/tools` excluded (wants a git checkout). That needed hassette 0.66 and integration 0.9.0, because 0.8.0's fixtures assert `MIN_API_SCHEMA_VERSION == 5` while the client release it needs declares 6. 0.66 also raises the `uvicorn[standard]` floor to 0.52.1, hence the uvicorn bump in this PR — say the word if you'd rather see that split out onto staging.
