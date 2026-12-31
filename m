From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightscout: init at 15.0.9, nixos/nightscout: init
Date: Thu, 31 Dec 2026 11:46:30 +0000
Message-ID: <609765.rc5108826713@nixpkgs.nixlore.dev>
In-Reply-To: <609765.patch.922df2717063@nixpkgs.nixlore.dev>
References: <609765@nixpkgs.nixlore.dev> <609765.patch.922df2717063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609765#discussion_r5108826713
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231114630.dBwU-U9Qfj2FTzPfIF9qiG91JPqf5tF8Qhm6mTiEFsE@z>

> diff --git a/nixos/modules/services/web-apps/nightscout.nix b/nixos/modules/services/web-apps/nightscout.nix
> @@ -0,0 +1,136 @@
> [...]
> +      default = null;
> +      description = ''
> +        Path to an environment file containing sensitive configuration such as `API_SECRET` and `MONGODB_URI`.
> +
> +        Values in this file override those specified in {option}`${opt.settings}`.
> +      '';
> +      example = "/run/secrets/nightscout.env";
> +    };

I doubt this is a good idea since it basically violates [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) and has no benefit since a path will get copied into the world-readable nix store anyway. Users should use a [proper secret managing scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes)
