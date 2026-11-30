From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:37 +0000
Message-ID: <582923.rc4738731491@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720117620@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720117620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738731491
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114937.uTHBDwCsw8Ay_j5Oe3O4ekSeWGeOhnsL7gi--_GwdnA@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    repo = "hassette";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-EbodQdt9yZZ7HTlnxFbw/Aa+SZ7f6322CSKEKOmyqxQ=";
> +  };
> +
> +  build-system = [ uv-build ];
> +
> +  # nixpkgs ships aiohttp 3.14.3, upstream requires >= 3.14.4.

Dropped: nixpkgs ships aiohttp 3.14.5 now, so the relax is not needed.
