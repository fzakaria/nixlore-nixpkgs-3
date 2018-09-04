From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 20:19:35 +0000
Message-ID: <45717.rc215053173@nixpkgs.nixlore.dev>
In-Reply-To: <45717.patch.80519362636c@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev> <45717.patch.80519362636c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#discussion_r215053173
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -79,11 +79,20 @@ let
> [...]
>    # and the packages that rely on them refactored accordingly.
> -  platformCompat = self: super: let
> -    inherit (super.stdenv) buildPlatform hostPlatform targetPlatform;
> -  in {
> -    inherit buildPlatform hostPlatform targetPlatform;
> -    inherit (buildPlatform) system;
> +  platformCompat = self: super: {
> +    buildPlatform = builtins.trace

I'm not sure if we need to deprecate these. To me it seems like the difference between using ```lib`` or ```stdenv.lib```. No obvious benefits for one over the other.
