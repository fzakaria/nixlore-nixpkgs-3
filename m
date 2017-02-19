From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Sun, 19 Feb 2017 10:40:10 +0000
Message-ID: <22585.rc101914043@nixpkgs.nixlore.dev>
In-Reply-To: <22585.patch.09f6b03b2e15@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev> <22585.patch.09f6b03b2e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#discussion_r101914043
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -176,6 +176,17 @@ in stdenv.mkDerivation {
> [...]
>          rm "$out"/lib/python*/plat-*/regen # refers to glibc.dev
> +
> +        # Determinism: Windows installers were not deterministic.
> +        # We're also not interested in building Windows installers.
> +        find "$out" -name 'wininst*.exe' | xargs -r rm -f
> +
> +        # Determinism: rebuild all bytecode
> +        # We exclude lib2to3 because that's Python 2 code which fails

here the reason is slightly different...but it includes incorrect syntax
