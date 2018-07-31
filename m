From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Tue, 31 Jul 2018 04:30:24 +0000
Message-ID: <43300.rc206392016@nixpkgs.nixlore.dev>
In-Reply-To: <43300.patch.563b9e075496@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev> <43300.patch.563b9e075496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#discussion_r206392016
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -18,15 +18,40 @@ let
> [...]
> +            "cp -r ${ghc}/lib/${ghc.name}/include $out/lib/${ghc.name}"}
> +      for conf in $out/lib/${ghc.name}/package.conf.d/*.conf; do
> +        substituteInPlace $conf --replace ${ghc} $out
> +      done
> +
> +      eval fixupPhase
> +    '';
> +  }; in builtins.listToAttrs (map (mkCoreLib ghc) (super.ghc.libraries or []));

Indentation?
