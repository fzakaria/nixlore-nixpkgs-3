From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Tue, 17 Sep 2019 08:47:05 +0000
Message-ID: <68935.rc325049415@nixpkgs.nixlore.dev>
In-Reply-To: <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r325049415
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -159,14 +146,25 @@ self: super: {
> [...]
> +
> +  # The test suite does not know how to find the 'alex' binary.
> +  # TODO dont fetch patch if https://github.com/simonmar/alex/issues/140 is resolved
> +  alex = overrideCabal (appendPatch super.alex (pkgs.fetchpatch {
> +    url = "https://github.com/simonmar/alex/commit/deaae6eddef5186bfd0e42e2c3ced39e26afa4d6.patch";
> +    sha256 = "1v40gmnw4lqyk271wngdwz8whpfdhmza58srbkka8icwwwrck3l5";
> +  })) (drv: {
> +    testSystemDepends = (drv.testSystemDepends or []) ++ [pkgs.which];

That override is already defined in `configuration-common.nix`. Why did you repeat it here?
