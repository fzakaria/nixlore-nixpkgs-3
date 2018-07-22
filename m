From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sun, 22 Jul 2018 11:08:54 +0000
Message-ID: <43865.rc204236416@nixpkgs.nixlore.dev>
In-Reply-To: <43865.patch.0c25079958ac@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.patch.0c25079958ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r204236416
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/futhark/default.nix b/pkgs/development/compilers/futhark/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cabal2nixPackage = callPackage ./package.nix {};
> +  src = callPackage ./src.nix {};
> +
> +  package = cabal2nixPackage.overrideAttrs (drv: { inherit src; });
> +
> +  path = stdenv.lib.makeBinPath [ gcc ];
> +
> +  wrapped = symlinkJoin {

Why do you use `symlinkJoin` with one one thing in `paths`?
