From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 06:32:04 +0000
Message-ID: <37252.rc175278686@nixpkgs.nixlore.dev>
In-Reply-To: <37252.patch.7435fa2ec71a@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.patch.7435fa2ec71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175278686
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -126,54 +124,77 @@ let
> [...]
> -  checkMetaAttr = k: v:
> -    if metaTypes?${k} then
> -      if metaTypes.${k}.check v then null else "key '${k}' has a value ${toString v} of an invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"
> -    else "key '${k}' is unrecognized; expected one of: \n\t      [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
> -  checkMeta = meta: if shouldCheckMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
> +  checkMeta = meta:
> +    if shouldCheckMeta
> +    then lib.types-simple.checkType metaType meta

Did you actually measure the evaluation time overhead this has?
