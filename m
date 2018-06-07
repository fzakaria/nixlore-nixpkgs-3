From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Thu, 07 Jun 2018 14:00:45 +0000
Message-ID: <41627.rc193757089@nixpkgs.nixlore.dev>
In-Reply-To: <41627.rc193755323@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev> <41627.rc193755323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#discussion_r193757089
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -12,7 +12,9 @@ rec {
>    # * https://nixos.org/nix/manual/#ssec-derivation
>    #   Explanation about derivations in general
>    mkDerivation =
> -    { name ? ""
> +    { name ? if builtins.hasAttr "pname" attrs && builtins.hasAttr "version" attrs

Yeah but I actually think version would be better because it's more frequently used than pname.
