From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Sat, 28 Jul 2018 03:09:25 +0000
Message-ID: <44127.rc205930846@nixpkgs.nixlore.dev>
In-Reply-To: <44127.patch.7d7c36f8be6b@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev> <44127.patch.7d7c36f8be6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#discussion_r205930846
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -0,0 +1,205 @@
> [...]
> +    port = mkOption {
> +      default = 8888;
> +      type = types.int;
> +      description = "Port to bind";
> +    };
> +
> +    ca = mkOption {
> +      default = "file:${cfg.dataDir}/ca.pem";

I think doing it like this would make the module system rebuild the man pages and stuff when somebody changes `cfg.dataDir`. Using `defaultText = "file:\${cfg.dataDir}/ca.pem", removing the `default = `, and setting `services.cfssl.ca = "file:${cfg.dataDir}/ca.pem"` in the config section at the bottom should fix that.

Same with the `caKey` option.
