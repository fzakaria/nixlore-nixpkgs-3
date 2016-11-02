From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Wed, 02 Nov 2016 21:53:23 +0000
Message-ID: <20108.rc86251170@nixpkgs.nixlore.dev>
In-Reply-To: <20108.rc86250580@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev> <20108.rc86250580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#discussion_r86251170
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -77,14 +73,19 @@ let
> [...]
> +      inherit system bootStdenv crossSystem config platform lib nixpkgsFun pkgs;
> +    };
>  
>    allPackages = self: super:
> -    let res = import ./all-packages.nix topLevelArguments res self;
> +    let res = import ./all-packages.nix
> +          { inherit system noSysDirs config crossSystem platform lib nixpkgsFun; }
> +          res self;

Hmm it's supposed to be beginning of `res` + 2, but that does look odd. Seeing that

``` nix
let # note newline
  foo = ...;
  bar = ...;
```

would be IMO proper style for multiple lets, I'll just unindent back to two from `let`.
