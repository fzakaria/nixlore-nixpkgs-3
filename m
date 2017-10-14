From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partition all-cabal-hashes into case-insensitive-safe components.
Date: Sat, 14 Oct 2017 11:59:49 +0000
Message-ID: <30290.rc144692824@nixpkgs.nixlore.dev>
In-Reply-To: <30290.rc144622813@nixpkgs.nixlore.dev>
References: <30290@nixpkgs.nixlore.dev> <30290.rc144622813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30290#discussion_r144692824
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
> @@ -1,11 +1,33 @@
> [...]
> -  rev = "901c2522e6797270f5ded4495b1a529e6c16ef45";
> -  sha256 = "0wng314y3yn6bbwa5ar254l7p8y99gsvm8ll4z7f3wg77v5fzish";
> -}
> +let partition-all-cabal-hashes = stdenv.mkDerivation
> +      { name = "partition-all-cabal-hashes";
> +        src = ./partition-all-cabal-hashes.c;
> +        unpackPhase = "true";
> +        buildInputs = [ pkgconfig libarchive glib ];

@Ericson2314 I'll make that change, but FWIW this is almost always going to be used at eval time and thus not cross-compiled.
