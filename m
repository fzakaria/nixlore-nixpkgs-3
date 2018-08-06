From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:52:03 +0000
Message-ID: <44556.rc208009443@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208009443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +      ) set));
> +
> +  # If cfg.mkTargetDirs is true,
> +  # .. select all attributes named "path" under declSpecs and resolve their directories for mkdir
> +  preStart = concatStringsSep "\n" [
> +    (optionalString cfg.mkTargetDirs
> +      (concatStringsSep " "
> +        (["mkdir -p"] ++ (uniqueFilter (catDirsRecursive (n: v: n == "path") cfg.declSpecs)))

I think `collect isString (filterAttrsRecursive (n: v: isAttrs v || n == "path") cfg.declSpecs)` will work too.

And I think the `dirOf` should be handled by bash instead, the `uniqueFilter` above isn't very nice.

Also you might want to map those directories through `lib.escapeShellArg`.
