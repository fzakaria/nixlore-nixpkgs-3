From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:22:15 +0000
Message-ID: <50891.rc447501676@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447370766@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447370766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447501676
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tinydns.nix b/lib/tinydns.nix
> @@ -0,0 +1,125 @@
> [...]
> +  inherit (lib) concatStrings concatMapStringsSep concatStringsSep
> +    getAttrFromPath getBin literalExample mapAttrsToList mkForce mkIf
> +    mkChangedOptionModule mkEnableOption mkOption mod optional optionalString
> +    remove singleton splitString types;
> +  inherit (builtins) attrNames genList head isFunction isString length
> +    removeAttrs replaceStrings stringLength substring tail;
> +
> +  _lib = rec {

The content looked too long to be bothered with correct indentation and rather take the real estate of the line length; in the image of all-packages.nix. Changed to correct indentation, as it doesn't matter much.
