From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 26 Oct 2026 07:40:29 +0000
Message-ID: <566470.rc4374922664@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4368187355@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4368187355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4374922664
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026074029.5BjnP9zTaFcPSc44qe4WqTJZW2MgyAghX_4OyV6WWZk@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,86 @@
> [...]
> +        Do not also run `t3 service install`: it installs a second,
> +        self-updating copy from npm outside the Nix store.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "t3code-cli" {
> +      example = "t3code-cli.override { enableClaude = true; }";
> +    };

as suggested by @yzhou216 - https://github.com/NixOS/nixpkgs/pull/555814 has already been approved, so this is planning for merging that first as the name will change.
