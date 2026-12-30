From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Wed, 30 Dec 2026 03:30:17 +0000
Message-ID: <597062.rc5093940898@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092234314@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092234314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5093940898
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -71,11 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      url = "https://github.com/sagemath/sage/commit/854ea0e546ee24ff09072ee77550b944b54f697c.patch?full_index=1";
> -      revert = true;
> -      hash = "sha256-j5evAmOtKEG4OVFb/w/SVY2vvP5BSkqHBDmnroh8XY0=";
> -    })
> +    ./patches/remove-pyi-references.patch
> +
> +    # https://github.com/sagemath/sage/pull/43269
> +    ./patches/fix-docbuild-builder-test.patch

Great catch.
