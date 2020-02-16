From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Sun, 16 Feb 2020 22:06:26 +0000
Message-ID: <79900.rc379937574@nixpkgs.nixlore.dev>
In-Reply-To: <79900.patch.38f1d70c01a2@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.patch.38f1d70c01a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r379937574
X-GitHub-Login: Profpatsch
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

what’s the reasoning behind this attribute? It doesn’t seem to contain anything that the others don’t expose.
