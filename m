From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 20:27:04 +0000
Message-ID: <45717.rc215055480@nixpkgs.nixlore.dev>
In-Reply-To: <45717.rc215053173@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev> <45717.rc215053173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#discussion_r215055480
X-GitHub-Login: Ericson2314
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

I agree these deprecations, unlike the others, are "fully explicit" so there's less a downside. But still, I think it benefits no one to have redundant bindings---I'd actually be for deprecating one of `lib` or `stdenv.lib` too for the same reason.
