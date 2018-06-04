From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, nixos: fix module aliases in presence of defaults
Date: Mon, 04 Jun 2018 09:49:40 +0000
Message-ID: <40418.rc192684015@nixpkgs.nixlore.dev>
In-Reply-To: <40418.patch.449d43fe01d9@nixpkgs.nixlore.dev>
References: <40418@nixpkgs.nixlore.dev> <40418.patch.449d43fe01d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40418#discussion_r192684015
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -669,22 +667,25 @@ rec {
> [...]
> +      options = setAttrByPath from (mkOption {
> +        inherit visible;
> +        description = "Alias of <option>${showOption to}</option>.";
> +        apply = x: use (toOf config);
> +      });
> +      config = mkMerge [
> +        {
> +          warnings = optional (warn && toOpt.isDefined)

This should be `fromOpt` and not `toOpt`. We want to warn uses of the renamed option, not uses of the new option.
