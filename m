From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 15:06:06 +0000
Message-ID: <593588.rc5003219425@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5003219425
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221150606.GMCPd7jPSJt3zn4j4QEeBQTu_t324HQQXq2guWymqi0@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,293 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = isPg && !cfg.database.createLocally -> cfg.settings.POSTGRES_HOST != null;
> +        message = "services.cleanuparr.settings.POSTGRES_HOST must be set when DATABASE_PROVIDER is \"postgres\" and database.createLocally is false.";
> +      }
> +      {
> +        assertion = isPg && !cfg.database.createLocally -> cfg.database.passwordFile != null;
> +        message = "services.cleanuparr.database.passwordFile must be set when DATABASE_PROVIDER is \"postgres\" and database.createLocally is false.";

Could a user have a locally hosted postgres database that isn't created with cleanuparr but still wants to use peer auth? I think this would prevent that
