From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Thu, 24 Dec 2026 06:41:15 +0000
Message-ID: <593588.rc5043115723@nixpkgs.nixlore.dev>
In-Reply-To: <593588.rc5003219425@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.rc5003219425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5043115723
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

That's true, I've added checks to allow for a non-module managed db. I was just assuming the module would manage it.
