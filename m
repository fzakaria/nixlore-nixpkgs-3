From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Sun, 20 Dec 2026 14:23:10 +0000
Message-ID: <593588.rc4993387558@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r4993387558
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220142310.nJK88H1ZOYtG3KKp7rqUQ7TiU7iRM8WtCfNfnBDv8N4@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,294 @@
> [...]
> +      {
> +        assertion = pgLocal -> cfg.settings.POSTGRES_USER == cfg.user;
> +        message = "services.cleanuparr.settings.POSTGRES_USER must match services.cleanuparr.user when database.createLocally is true, since peer authentication matches on the OS username.";
> +      }
> +    ]
> +    ++ map (name: {
> +      assertion = !(cfg.settings ? ${name});
> +      message = "services.cleanuparr.settings.${name} is managed by the module and must not be set.";

Why do this? Feels like a warning at best, users could still put it in an env var file and this wouldn’t catch it. I thunk we should drop this.
