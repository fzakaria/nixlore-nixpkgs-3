From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Wed, 03 Apr 2019 12:54:57 +0000
Message-ID: <56719.rc271727232@nixpkgs.nixlore.dev>
In-Reply-To: <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r271727232
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +      listenPort = mkOption  {
> +        type = types.int;
> +        default = 8080;
> +        description = ''
> +          The port the daemon will listen on.
> +        '';
> +      };

can we add an `extraOptions` attrset option, in case I'd like to use some of the more advanced miniflux features? Those could then simply be added to `systemd.services.miniflux.environment`.
