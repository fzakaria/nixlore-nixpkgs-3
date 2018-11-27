From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 01:47:16 +0000
Message-ID: <51091.rc236493681@nixpkgs.nixlore.dev>
In-Reply-To: <51091.patch.ec3d829257d3@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev> <51091.patch.ec3d829257d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#discussion_r236493681
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -223,35 +226,19 @@ let
> [...]
> -    else
> -      {
> -        version = "7.2.11";
> -        sha256 = "1idlv04j1l2d0bn5nvfrapcpjh6ayj1n4y80lqvnp5h75m07y3aa";
> -      }
> -  );
> +    # https://bugs.php.net/bug.php?id=76826
> +    extraPatches = optional stdenv.isDarwin [ ./php72-darwin-isfinite.patch ];

Same here
