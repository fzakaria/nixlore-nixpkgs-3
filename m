From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor Synapse plugins, add matrix-synapse-pam
Date: Mon, 01 Jun 2020 07:56:56 +0000
Message-ID: <70327.rc433093300@nixpkgs.nixlore.dev>
In-Reply-To: <70327.patch.cd92184f3de5@nixpkgs.nixlore.dev>
References: <70327@nixpkgs.nixlore.dev> <70327.patch.cd92184f3de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70327#discussion_r433093300
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -118,6 +121,14 @@ in {
>            Overridable attribute of the matrix synapse server package to use.
>          '';
>        };
> +      plugins = mkOption {
> +        type = types.listOf types.package;
> +        default = with pkgs.matrix-synapse-plugins; [ matrix-synapse-ldap3 matrix-synapse-pam ];

```suggestion
        default = with pkgs.matrix-synapse-plugins; [ ];
```
