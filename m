From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Mon, 17 Feb 2020 00:21:05 +0000
Message-ID: <79900.rc379947444@nixpkgs.nixlore.dev>
In-Reply-To: <79900.rc379937574@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.rc379937574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r379947444
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -0,0 +1,28 @@
> [...]
> +    in
> +      { inherit buildDhallPackage;
> +
> +        dhall-kubernetes =
> +          callPackage ../development/dhall-modules/dhall-kubernetes.nix { };
> +
> +        dhall-packages =
> +          callPackage ../development/dhall-modules/dhall-packages.nix { };

`dhall-packages` does not just re-export other Dhall packages.  `dhall-packages` provides new functionality of its own (like Argo CD bindings, for example)
