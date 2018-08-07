From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 17:27:18 +0000
Message-ID: <44556.rc208317481@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc207999634@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc207999634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208317481
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +        These will be added to the Nix store, so they will be world readable.
> +      '';
> +    };
> +
> +    mkTargetDirs = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = "Determines whether target directories (including parents) should be created for keys and certs in declarative specs.";

Removed option `mkTargetDirs` as part of https://github.com/NixOS/nixpkgs/pull/44556/commits/e77155cbf3eafde44bc923e6f19b0e974a86c8f2
