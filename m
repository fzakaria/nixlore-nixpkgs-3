From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed GHCJS
Date: Fri, 19 Jan 2018 08:03:09 +0000
Message-ID: <34037.rc162556612@nixpkgs.nixlore.dev>
In-Reply-To: <34037.patch.fcc8cae88d54@nixpkgs.nixlore.dev>
References: <34037@nixpkgs.nixlore.dev> <34037.patch.fcc8cae88d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34037#discussion_r162556612
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
> @@ -68,4 +68,9 @@ self: super: {
>    # inline-c > 0.5.6.0 requires template-haskell >= 2.12
>    inline-c = super.inline-c_0_5_6_1;
>    inline-c-cpp = super.inline-c-cpp_0_1_0_0;
> +
> +  # Newer versions require Cabal-2.0, and overrideScope is
> +  # inappropriate for libraries.
> +  haddock-api = self.haddock-api_2_17_4;
> +  haddock = self.callHackage "haddock" "2.17.4" {};

What's the right way to do this? How can I get `self.haddock_2_17_4` into `hackage-packages.nix`? /cc @peti
