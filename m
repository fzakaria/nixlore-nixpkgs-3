From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78615 from msteen/bitwarden_rs
Date: Tue, 28 Jan 2020 11:58:47 +0000
Message-ID: <78615.rc371760275@nixpkgs.nixlore.dev>
In-Reply-To: <78615.patch.44dff8921599@nixpkgs.nixlore.dev>
References: <78615@nixpkgs.nixlore.dev> <78615.patch.44dff8921599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78615#discussion_r371760275
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -18,15 +18,33 @@ let
> [...]
> +      ) cfg.config));
> +    in { DATA_FOLDER = "/var/lib/bitwarden_rs"; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
> +      WEB_VAULT_FOLDER = "${pkgs.bitwarden_rs-vault}/share/bitwarden_rs/vault";
> +    } // configEnv;
> +
> +  configFile = pkgs.writeText "bitwarden_rs.env" (concatStrings (mapAttrsToList (name: value: "${name}=${value}\n") configEnv));
> +
> +  bitwarden_rs = pkgs.bitwarden_rs.override { inherit (cfg) dbBackend; };

Does this mean that somebody using bitwarden_rs with mysql support needs to recompile the package? I'd prefer to have e.g. `bitwarden_rs-mysql`, `bitwarden_rs-postgres` and `bitwarden_rs-sqlite` (which defaults to `bitwarden_rs-sqlite`) to ensure that everything's built by Hydra.
