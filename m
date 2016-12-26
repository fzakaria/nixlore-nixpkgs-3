From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve release-cross tests
Date: Mon, 26 Dec 2016 00:49:05 +0000
Message-ID: <21414.rc93835665@nixpkgs.nixlore.dev>
In-Reply-To: <21414.patch.1d0e91831be9@nixpkgs.nixlore.dev>
References: <21414@nixpkgs.nixlore.dev> <21414.patch.1d0e91831be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21414#discussion_r93835665
X-GitHub-Login: DavidEGrayson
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

The expression in parentheses is really just  a verbose way of writing `testEqual`.
