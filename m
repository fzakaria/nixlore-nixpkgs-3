From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: fixed cross-compilation
Date: Tue, 27 Aug 2019 15:14:36 +0000
Message-ID: <67490.rc318139949@nixpkgs.nixlore.dev>
In-Reply-To: <67490.rc318124339@nixpkgs.nixlore.dev>
References: <67490@nixpkgs.nixlore.dev> <67490.rc318124339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67490#discussion_r318139949
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
> @@ -11,6 +11,17 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/P-H-C/phc-winner-argon2/commit/cd1c1d8d204e4ec4557e358013567c097cb70562.patch";
> +      sha256 = "169pyplxlbznxkacpssbj9aanh24bqfgff47ar8zgdqs31174xip";
> +    })
> +  ];
> +
> +  # Fix cross-compilation
> +  makeFlags = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) ["AR=${stdenv.hostPlatform.config}-ar"];

@matthewbauer I assume that ${stdenv.cc.targetPrefix} is a no-op when natively-building?
