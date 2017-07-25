From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Tue, 25 Jul 2017 17:09:07 +0000
Message-ID: <27629.rc129366612@nixpkgs.nixlore.dev>
In-Reply-To: <27629.patch.e50f3d37e9c3@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.patch.e50f3d37e9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129366612
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
> @@ -0,0 +1,301 @@
> [...]
> +    rapidjson
> +    spdlog
> +    boringssl
> +  ];
> +
> +  # Envoy checks at runtime that the git sha is valid,
> +  # so we really can't avoid putting some sort of sha here.
> +  rev = "3afc7712a04907ffd25ed497626639febfe65735";

I presume this is the commit matching the `"v${version}"` tag ... it would be cool if there were a way to collect this commit sha at build time instead of relying on humans to keep the two in sync.
