From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightscout: init at 15.0.9, nixos/nightscout: init
Date: Thu, 31 Dec 2026 12:10:59 +0000
Message-ID: <609765.rc5109006234@nixpkgs.nixlore.dev>
In-Reply-To: <609765.rc5108826713@nixpkgs.nixlore.dev>
References: <609765@nixpkgs.nixlore.dev> <609765.rc5108826713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609765#discussion_r5109006234
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231121059.XS3t4C4P3JnzECKvWcdV6G7NyYjNJ7J_lfTP5LwfbdE@z>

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

Is this not the way to do it? This allows people to pass a, for example, sops path which would just be a reference to a path which doesn't get copied over?
```
environmentFile = config.sops.secrets."some-secret".path;
```
