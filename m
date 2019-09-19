From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs86: Bump ghc-8.6 branch, fix build.
Date: Thu, 19 Sep 2019 01:20:58 +0000
Message-ID: <68989.rc325955667@nixpkgs.nixlore.dev>
In-Reply-To: <68989.patch.003ccaeaf079@nixpkgs.nixlore.dev>
References: <68989@nixpkgs.nixlore.dev> <68989.patch.003ccaeaf079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68989#discussion_r325955667
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix b/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
> @@ -1,7 +1,11 @@
> -{ haskellLib }:
> +{ haskellLib, happy_1_19_5 }:

Shouldn't you just use `self.happy_1_19_5` rather than passing it in this way? Why is this version needed anyway?
