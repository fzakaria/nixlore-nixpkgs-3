From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 25 Dec 2019 02:57:39 +0000
Message-ID: <76349.rc361245866@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361245866
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -281,46 +281,28 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
>        let

I know this isn't directly related to this PR, but could you add a small comment to the `shellFor` documentation about what other arguments you can pass to `shellFor`?

For example, I think most people will be interested in `buildInputs`, where you can add things like `cabal-install` and `ghcid`.
