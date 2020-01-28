From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78615 from msteen/bitwarden_rs
Date: Tue, 28 Jan 2020 12:29:24 +0000
Message-ID: <78615.rc371773074@nixpkgs.nixlore.dev>
In-Reply-To: <78615.rc371760275@nixpkgs.nixlore.dev>
References: <78615@nixpkgs.nixlore.dev> <78615.rc371760275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78615#discussion_r371773074
X-GitHub-Login: msteen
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

Good suggestion! I have added those packages to `pkgs/top-level/all-packages.nix`. This should let Hydra prebuilt them AFAIK, since the line you commented on would produce the same derivation as those when supplied with one of the allowed backend names. I only changed your `postgres` to `postgresql` as that is how the feature flag for it is called in bitwarden_rs and how it is named in nixpkgs.
