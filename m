From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 14 Jul 2017 00:22:12 +0000
Message-ID: <27319.rc127362404@nixpkgs.nixlore.dev>
In-Reply-To: <27319.rc127362343@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev> <27319.rc127362343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#discussion_r127362404
X-GitHub-Login: Ericson2314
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

I'll need to think about it.
