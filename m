From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Tue, 21 Apr 2020 19:59:08 +0000
Message-ID: <85687.rc412451091@nixpkgs.nixlore.dev>
In-Reply-To: <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r412451091
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
> @@ -0,0 +1,296 @@
> [...]
> +        type = types.listOf types.str;
> +        default = [ "super" "administrators" ];
> +        description = ''
> +          The realm where users are allowed to login as administrators.
> +        '';
> +      };
> +
> +      databaseURI = mkOption {

Does this promote users to store secrets in the nix store? If so maybe a set of `database` options, including a `passwordFile` would be a better choice.
