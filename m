From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sun, 29 Apr 2018 21:51:04 +0000
Message-ID: <37254.rc184896179@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.6c7fb304c7c4@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.6c7fb304c7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r184896179
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/setup.nix b/pkgs/development/haskell-modules/setup.nix
> @@ -0,0 +1,42 @@
> [...]
> +  preBuild = ''
> +    setupPackageConfDir="$TMPDIR/setup-package.conf.d"
> +    mkdir -p "$setupPackageConfDir"
> +
> +    # Add the setupHaskellDepends to a custom package-db,
> +    # which ghc will be provided with.
> +
> +    for p in ${lib.escapeShellArgs setupHaskellDepends}; do

Here propagated setup dependencies are not taken into account. That is, your pkgdb will contain only immediate setup dependencies but their transitive dependencies will not be in it, so it won’t compile.
