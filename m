From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Apple SDK: bump to 10.12
Date: Fri, 23 Mar 2018 05:32:49 +0000
Message-ID: <37403.rc176642315@nixpkgs.nixlore.dev>
In-Reply-To: <37403.patch.2f8153febd16@nixpkgs.nixlore.dev>
References: <37403@nixpkgs.nixlore.dev> <37403.patch.2f8153febd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37403#discussion_r176642315
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -225,7 +221,8 @@ in rec {
>  
>    bareFrameworks = stdenv.lib.mapAttrs framework (import ./frameworks.nix {
>      inherit frameworks libs;
> -    inherit (pkgs.darwin) CF cf-private libobjc;
> +    inherit (pkgs.darwin) cf-private libobjc;
> +    CF = CoreFoundation;

@copumpkin @LnL7 
How do you all feel about this? It gives an "impure" CF to already impure frameworks. This should improve our support for these frameworks, at the expense of less purity in our CF.

I'll probably just leave it here for now with the hope being that Apple updates CF in the next year or so.
