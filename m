From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Ghcjs 8.2 & 8.4
Date: Thu, 17 May 2018 15:53:51 +0000
Message-ID: <40392.rc189010825@nixpkgs.nixlore.dev>
In-Reply-To: <40392.patch.c41675bce0ce@nixpkgs.nixlore.dev>
References: <40392@nixpkgs.nixlore.dev> <40392.patch.c41675bce0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40392#discussion_r189010825
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/mk-stage0.nix b/pkgs/development/compilers/ghcjs-ng/mk-stage0.nix
> @@ -0,0 +1,25 @@
> [...]
> +, yq
> +}:
> +
> +runCommand "stage0.nix" {
> +  buildInputs = [cabal2nix yq];
> +} ''
> +  (
> +    printf '{ callPackage, configuredSrc }:\n\n{\n\n'

Might be worth a comment explaining what this is doing O_O
