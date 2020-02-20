From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 20 Feb 2020 01:06:05 +0000
Message-ID: <80582.rc381636083@nixpkgs.nixlore.dev>
In-Reply-To: <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev> <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#discussion_r381636083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -14,32 +14,57 @@ let
> [...]
> +          else let
> +            # Evaluate mkIf/mkMerge with `lib.dischargeProperties` and append the
> +            # value to the list of declarations. If a value is `null`, it means that
> +            # it was not declared in one of the configs and can be ignored.
> +            appendVal = all: value_: next:
> +              let
> +                # FIXME support `mkMerge [{ snens = mkIf cond val; }]`
> +                discharged = dischargeProperties value_;

As mentioned in the comment, `mk{If,Merge,Before,...}` aren't evaluated inside a `mkMerge` (`mkMerge [ (mkIf cond { /* ... */ } ]`) works fine though). IMHO this would make the code even more complex, but are there any suggestions how fix this? :)
