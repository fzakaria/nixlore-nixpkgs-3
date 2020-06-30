From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 02:28:47 +0000
Message-ID: <50891.rc447370766@nixpkgs.nixlore.dev>
In-Reply-To: <50891.r439622440@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.r439622440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447370766
X-GitHub-Login: aszlig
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

What's the reason for not indenting the following lines by 4 spaces?
