From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell optional separate bin output
Date: Sat, 30 Mar 2019 13:03:05 +0000
Message-ID: <58525.rc270624960@nixpkgs.nixlore.dev>
In-Reply-To: <58525.patch.b06201bf6f42@nixpkgs.nixlore.dev>
References: <58525@nixpkgs.nixlore.dev> <58525.patch.b06201bf6f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58525#discussion_r270624960
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -94,6 +94,8 @@ self: super: builtins.intersectAttrs super {
>    # Won't find it's header files without help.
>    sfml-audio = appendConfigureFlag super.sfml-audio "--extra-include-dirs=${pkgs.openal}/include/AL";
>  
> +  cachix = enableSeparateBinOutput super.cachix;

Think this should be in configuration-nix?
