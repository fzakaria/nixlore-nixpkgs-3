From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve release-cross tests
Date: Thu, 29 Dec 2016 17:32:15 +0000
Message-ID: <21414.rc94159955@nixpkgs.nixlore.dev>
In-Reply-To: <21414.rc93835665@nixpkgs.nixlore.dev>
References: <21414@nixpkgs.nixlore.dev> <21414.rc93835665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21414#discussion_r94159955
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -20,39 +22,68 @@ let
> [...]
> +    # cause false negatives.
> +    testEqualOne = path: system: let
> +      f = attrs: builtins.toString (lib.getAttrFromPath path (allPackages attrs));
> +    in assert f { inherit system; } == f { inherit system crossSystem; }; true;
> +
> +    testEqual = path: systems: forAllSupportedSystems systems (testEqualOne path);
> +
> +    mapTestEqual = lib.mapAttrsRecursive (path: systems: testEqual path systems);

Oh hah! A few refactors in and I totally missed that worthless eta expansion. Thanks!
