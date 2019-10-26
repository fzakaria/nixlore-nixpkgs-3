From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Sat, 26 Oct 2019 10:33:52 +0000
Message-ID: <63589.rc339295392@nixpkgs.nixlore.dev>
In-Reply-To: <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r339295392
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,172 @@
> [...]
> +        '';
> +      };
> +
> +      serviceDependencies = mkOption {
> +        type = with types; listOf str;
> +        default = [ ];
> +        example = literalExample ''
> +          [ "matrix-synapse.service" ]

we could automatically add this dependency e.g. if `services.matrix-synapse.enable == true`.
