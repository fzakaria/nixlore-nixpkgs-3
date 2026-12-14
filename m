From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Mon, 14 Dec 2026 20:56:58 +0000
Message-ID: <602453.rc4920105463@nixpkgs.nixlore.dev>
In-Reply-To: <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev> <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#discussion_r4920105463
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214205658.E-McKRKJtuvXnABTlfNkny0VzSabQuZavXPKdQ0wWzI@z>

> diff --git a/nixos/modules/services/hardware/minkipc.nix b/nixos/modules/services/hardware/minkipc.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    extraPackages = mkOption {
> +      type = types.listOf types.package;
> +      default = [ ];
> +      description = "Additional client or diagnostic packages to install.";
> +    };
> +
> +    trustedApplicationPackages = mkOption {

This is kept to follow `services.tee-supplicant` API style, however, currently on my glymur (x2 elite) machine QTEE tries to load 7 "test" TAs and PKCS11 TA, but none of them are supplied by the firmware

Thus, this option is kept for the future
