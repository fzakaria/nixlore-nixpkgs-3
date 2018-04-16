From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtrack package and service
Date: Mon, 16 Apr 2018 21:30:38 +0000
Message-ID: <39008.rc181891978@nixpkgs.nixlore.dev>
In-Reply-To: <39008.patch.000482ffc470@nixpkgs.nixlore.dev>
References: <39008@nixpkgs.nixlore.dev> <39008.patch.000482ffc470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39008#discussion_r181891978
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
> @@ -0,0 +1,160 @@
> [...]
> +    };
> +
> +    statePath = mkOption {
> +      description = ''
> +        Where to keep the youtrack database.
> +      '';
> +      type = types.string;
> +      default = "/var/youtrack";

Ok, if this path is also used by upstream. Otherwise `/var/lib/youtrack`.
