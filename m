From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Sun, 16 Feb 2020 22:08:05 +0000
Message-ID: <79900.rc379937695@nixpkgs.nixlore.dev>
In-Reply-To: <79900.patch.38f1d70c01a2@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.patch.38f1d70c01a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r379937695
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -0,0 +1,28 @@
> [...]
> +, newScope
> +, overrides ? (self: super: {})
> +}:
> +
> +let
> +  packages = self:
> +    let
> +      callPackage = newScope self;

Not a fan of the complexity introduced by this scoping override (not a fan of how `haskellPackages` overcomplicates many things in general). Can we keep it simple? `let` is a great idea.
