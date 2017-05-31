From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Wed, 31 May 2017 00:19:19 +0000
Message-ID: <26130.rc119246264@nixpkgs.nixlore.dev>
In-Reply-To: <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev> <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#discussion_r119246264
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +      ${optionalString (cfg.listener.tls_cipher_suites != null)''
> +        tls_cipher_suites = \"${cfg.listener.tls_cipher_suites}\"
> +      ''}
> +
> +      ${if cfg.listener.tls_prefer_server_cipher_suites  then "tls_prefer_server_cipher_suites = \"true\"" else "tls_prefer_server_cipher_suites = \"false\"" } 
> +
> +      ${if cfg.listener.tls_require_and_verify_client_cert then "tls_require_and_verify_client_cert = \"true\"" else "tls_require_and_verify_client_cert = \"false\"" }

You could use:

    tls_require_and_verify_client_cert = "${boolToString cfg.listener.tls_require_and_verify_client_cert}";

or even abstract it some more and use it on more places:

    let boolOption = name: opt: "${name} = \"${boolToString opt}\"";
    in ''
      ${boolOption "tls_prefer_server_cipher_suites" cfg.listener.tls_require_and_verify_client_cert}
    '';

So you don't have to repeat yourself. Same with the string options. :)
