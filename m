From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor Synapse plugins, add matrix-synapse-pam
Date: Sat, 05 Oct 2019 10:27:43 +0000
Message-ID: <70327.rc331742150@nixpkgs.nixlore.dev>
In-Reply-To: <70327.patch.cd92184f3de5@nixpkgs.nixlore.dev>
References: <70327@nixpkgs.nixlore.dev> <70327.patch.cd92184f3de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70327#discussion_r331742150
X-GitHub-Login: pacien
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
> +        defaultText = "with pkgs.matrix-synapse-plugins [ matrix-synapse-ldap3 matrix-synapse-pam ]";

Maybe those plugins shouldn't be enabled by default, in particular the newly introduced one.
