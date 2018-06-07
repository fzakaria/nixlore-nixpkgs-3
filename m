From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Thu, 07 Jun 2018 13:56:06 +0000
Message-ID: <41627.rc193755323@nixpkgs.nixlore.dev>
In-Reply-To: <41627.patch.ee16a1de73e9@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev> <41627.patch.ee16a1de73e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#discussion_r193755323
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

Can you update "pos" above as well? It is used to find line numbers in traces. I think we need to also look for "version" before name for this to work correctly.
