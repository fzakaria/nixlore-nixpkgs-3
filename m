From: "ijaketak" <ijaketak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.dhall_1_28_0 and spago
Date: Fri, 20 Dec 2019 03:44:23 +0000
Message-ID: <75931.rc360217436@nixpkgs.nixlore.dev>
In-Reply-To: <75931.rc360144694@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev> <75931.rc360144694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931#discussion_r360217436
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -637,6 +637,19 @@ self: super: builtins.intersectAttrs super {
> [...]
> +  # prettyprinter-1.5.1 fixes the specific bug.
> +  # https://github.com/dhall-lang/dhall-haskell/commit/dedd5e0ea6fd12f87d887af3d2220eebc61ee8af
> +  dhall_1_28_0 =
> +    let
> +      prettyprinter-ansi-terminal = super.prettyprinter-ansi-terminal.override { prettyprinter = super.prettyprinter_1_5_1; };
> +    in
> +      super.dhall_1_28_0.override {
> +        prettyprinter = super.prettyprinter_1_5_1;

Done.
