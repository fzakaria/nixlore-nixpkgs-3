From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:34:46 +0000
Message-ID: <64309.rc304106921@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304106921
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,112 @@
> [...]
> +let
> +  cfg = config.services.clight;
> +
> +  toConf = { isAttr ? false }@args: v:
> +    if builtins.isFloat v then toString v
> +    else if isList v then "[ " + concatMapStringsSep ", " (toConf {}) v + " ]"
> +    else if isAttr && isString v then toString v
> +    else generators.toPretty {} v;

Once the type is fully specified, there should be enough few possible types here that you probably don't need to use generators (which I don't like because its format isn't specified).
