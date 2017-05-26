From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Fri, 26 May 2017 20:22:21 +0000
Message-ID: <26130.rc118782826@nixpkgs.nixlore.dev>
In-Reply-To: <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev> <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#discussion_r118782826
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -0,0 +1,196 @@
> [...]
> +          default = "false";
> +          description = ''
> +             The minimum supported version of TLS. Accepted values are "tls10", "tls11" or "tls12".
> +          '';
> +        };
> +
> +        tls_require_and_verify_client_cert = mkOption {
> +          type = types.str;

This should be `types.bool`.
