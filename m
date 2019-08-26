From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 17:57:45 +0000
Message-ID: <67510.rc317722450@nixpkgs.nixlore.dev>
In-Reply-To: <67510.rc317691377@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev> <67510.rc317691377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#discussion_r317722450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p "$out/bin"
> +    ${lib.concatMapStringsSep "\n" (bin: ''
> +      mv ${lib.escapeShellArgs [ bin "${placeholder "out"}/bin/${bin}" ]}
> +    '') (lib.attrNames crystalBinaries)}
> +    runHook postInstall
> +  '';
> +
> +  meta = args.meta or {} // {

It's parsed as `(args.meta or {}) // { ... }`, so this prevents it from failing when `args` doesn't have `meta`
