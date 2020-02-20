From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 20 Feb 2020 01:04:56 +0000
Message-ID: <80582.rc381635795@nixpkgs.nixlore.dev>
In-Reply-To: <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev> <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#discussion_r381635795
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -14,32 +14,57 @@ let
> [...]
> +            result = sortProperties (filterOverrides allDeclarations);
> +
> +            # Merge all declarations (if a list or an attr-set is given, those can be merged together),
> +            # if a "unique" value is given, it's ensured that no conflicting definitions exist.
> +            #
> +            # FIXME This is missing support for separatedString!
> +            merge = let h = (head result).value or null; in
> +              if isList h || isAttrs h then mergeDefaultOption else mergeOneOption;

As mentioned in the comment, `separatedString` doesn't work here. As `recursiveUpdate` did silent overrides, this never worked before, but are there any suggestions how to fix this as well? :)
