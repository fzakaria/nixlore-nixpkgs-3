From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Wed, 16 Dec 2026 22:35:48 +0000
Message-ID: <523085.rc4954285892@nixpkgs.nixlore.dev>
In-Reply-To: <523085.patch.41c03ede25c9@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.patch.41c03ede25c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4954285892
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216223548.eO1e1sfLYDa_iEkghxSvNVsvZxqvk34z-laXLtpYL48@z>

> diff --git a/nixos/modules/services/web-apps/musivault.nix b/nixos/modules/services/web-apps/musivault.nix
> @@ -0,0 +1,192 @@
> [...]
> +      }
> +      // cfg.environment;
> +
> +      preStart = ''
> +        mkdir -p /var/lib/musivault/uploads/covers
> +        mkdir -p /var/lib/musivault/logs/imports
> +        mkdir -p /var/lib/musivault/logs/audits
> +      '';

Should these be `cfg.dataDir`?
