From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 14 Jul 2017 00:24:58 +0000
Message-ID: <27319.rc127362688@nixpkgs.nixlore.dev>
In-Reply-To: <27319.rc127362343@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev> <27319.rc127362343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#discussion_r127362688
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -7,26 +7,24 @@
> [...]
> -in
> -
> -  extensible-self
> +in (extends overrides
> +     (extends packageSetConfig
> +       (extends compilerConfig
> +         (extends commonConfiguration
> +           (extends nixConfiguration haskellPackages))))) self

Are you talking about the `self`? There's no reason it *shouldn't* be the final output, and I didn't want to have to pass around two different `self`s
