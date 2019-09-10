From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 10 Sep 2019 03:02:15 +0000
Message-ID: <68378.rc322534405@nixpkgs.nixlore.dev>
In-Reply-To: <68378.rc322520575@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.rc322520575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322534405
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -68,19 +79,23 @@ in
> [...]
> -        example = "queue=default,docker=true,ruby2=true";
> +      tags = mkOption {
> +        type = let
> +          commasToAttrs = commas: builtins.foldl'
> +            (prev: cur: let pair = builtins.split "=" cur; in
> +                 prev // {"${lib.head pair}" = lib.last pair; })
> +            {} (lib.remove [] (builtins.split "," commas)); in
> +          types.coercedTo types.str commasToAttrs (types.attrsOf types.str);

Given we're changing a lot of things in the module anyways, and break backwards compat, we can probably get rid of the old syntax too, WDYT?
