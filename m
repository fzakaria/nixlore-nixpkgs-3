From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightscout: init at 15.0.9, nixos/nightscout: init
Date: Thu, 31 Dec 2026 11:38:20 +0000
Message-ID: <609765.rc5108769690@nixpkgs.nixlore.dev>
In-Reply-To: <609765.patch.922df2717063@nixpkgs.nixlore.dev>
References: <609765@nixpkgs.nixlore.dev> <609765.patch.922df2717063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609765#discussion_r5108769690
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231113820.OJtK-2GUVyXsa1_b2zsQcQJo5_2Rd7YR4IDwhM4OKCc@z>

> diff --git a/nixos/modules/services/web-apps/nightscout.nix b/nixos/modules/services/web-apps/nightscout.nix
> @@ -0,0 +1,136 @@
> [...]
> +        Path to an environment file containing sensitive configuration such as `API_SECRET` and `MONGODB_URI`.
> +
> +        Values in this file override those specified in {option}`${opt.settings}`.
> +      '';
> +      example = "/run/secrets/nightscout.env";
> +    };
> +
> +    settings = lib.mkOption {

nit: Maybe this should be called `environment`?
