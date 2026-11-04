From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 15:50:25 +0000
Message-ID: <582923.rc4469799069@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4469007189@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4469007189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469799069
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104155025.YMevkijlz_KJqUu6rRT-zUJXZRgJdztl70IwAUsChzY@z>

> diff --git a/pkgs/development/python-modules/hassette-client/default.nix b/pkgs/development/python-modules/hassette-client/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "hassette_client";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-UxKAE0Go4IijiOWX1XEETNSM7XKYMv7pEu3IukoghLE=";
> +  };
> +
> +  build-system = [ uv-build ];

They require uv_build >=0.10,<0.14 and nixpkgs has 0.12.5, so nothing to unpin.
