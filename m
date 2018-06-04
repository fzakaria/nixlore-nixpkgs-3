From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, nixos: fix module aliases in presence of defaults
Date: Mon, 04 Jun 2018 09:52:04 +0000
Message-ID: <40418.rc192684682@nixpkgs.nixlore.dev>
In-Reply-To: <40418.patch.449d43fe01d9@nixpkgs.nixlore.dev>
References: <40418@nixpkgs.nixlore.dev> <40418.patch.449d43fe01d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40418#discussion_r192684682
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -669,22 +667,25 @@ rec {
> [...]
> +        apply = x: use (toOf config);
> +      });
> +      config = mkMerge [
> +        {
> +          warnings = optional (warn && toOpt.isDefined)
> +            "The option `${showOption from}' defined in ${showFiles toOpt.files} has been renamed to `${showOption to}'.";
> +        }
> +        (mkIf (fromOpt.isDefined) (setAttrByPath to (mkMerge fromOpt.definitions)))

This sounds like `mkAliasAndWrapDefinitions (setAttrByPath to) fromOpt` ?
