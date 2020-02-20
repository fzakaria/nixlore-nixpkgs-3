From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 20 Feb 2020 01:07:47 +0000
Message-ID: <80582.rc381636521@nixpkgs.nixlore.dev>
In-Reply-To: <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev> <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#discussion_r381636521
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -14,32 +14,57 @@ let
> [...]
> -      in traceXIfNot isConfig;
> -    merge = args: fold (def: mergeConfig def.value) {};
> +    check = isConfig;
> +    merge = loc: defs:
> +      let
> +        # Ensure that each attribute from nixpkgs.config appears at the
> +        # first iteration to make sure that nothing is lost.
> +        allValues = fold recursiveUpdate {} defs;

I'm aware that this is a gross hack to make sure that any attr-names that are defined in any moduel taken into account is known to the merger. Are there any suggestions for a better workaround? :)
