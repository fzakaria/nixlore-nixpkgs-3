From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 06:20:47 +0000
Message-ID: <37252.rc175339173@nixpkgs.nixlore.dev>
In-Reply-To: <37252.patch.7435fa2ec71a@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.patch.7435fa2ec71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175339173
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -133,45 +133,61 @@ let
> [...]
> -    else "key '${k}' is unrecognized; expected one of: \n\t      [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
> -  checkMeta = meta: if shouldCheckMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
> +  metaType = with lib.types-simple;
> +    let
> +      # TODO: use the types from lib/systems/parse.nix
> +      # any should be lib.systems.parsed.types.system
> +      system = any;
> +      platform = union [ string any ];

@Ericson2314 This is where I stub out the platform types at the moment.
