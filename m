From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sun, 27 Nov 2016 20:40:53 +0000
Message-ID: <15043.rc89698960@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89673078@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89673078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89698960
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -72,75 +57,9 @@ let
> [...]
> -  #  pkgs.overridePackages (self: super: {
> -  #    foo = super.foo.override { ... };
> -  #  }
> -  #
> -  # The result is `pkgs' where all the derivations depending on `foo'
> -  # will use the new version.
> +  # Partially apply some args for building phase pkgs sets
> +  pkgs = import ./stage.nix ({

Ok, I did some `s/phase/stage/` which should help. We already use "phase' for `mkDerivation`, and "stage" for this.
