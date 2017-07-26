From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Wed, 26 Jul 2017 00:59:25 +0000
Message-ID: <27629.rc129461884@nixpkgs.nixlore.dev>
In-Reply-To: <27629.rc129366612@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.rc129366612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129461884
X-GitHub-Login: cstrahan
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

Yeah, that part kind of bums me out. I might see if I can patch out the self-destruct code that panics when the SHA doesn't look right, and then we could just use `version`.
