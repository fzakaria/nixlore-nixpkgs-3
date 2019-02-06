From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Wed, 06 Feb 2019 15:06:47 +0000
Message-ID: <55320.rc254308177@nixpkgs.nixlore.dev>
In-Reply-To: <55320.patch.4a5f1bb9bc7a@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev> <55320.patch.4a5f1bb9bc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#discussion_r254308177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-synapse.nix b/nixos/tests/matrix-synapse.nix
> @@ -8,23 +36,31 @@ import ./make-test.nix ({ pkgs, ... } : {
> [...]
>      # Since 0.33.0, matrix-synapse doesn't allow underscores in server names
>      serverpostgres = args: {
> -      services.matrix-synapse.enable = true;
> -      services.matrix-synapse.database_type = "psycopg2";
> +      services.matrix-synapse = {
> +        enable = true;
> +        database_type = "psycopg2";
> +        tls_certificate_path = "${cert}";

```suggestion
        tls_certificate_path = cert;
```
