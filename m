From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partition all-cabal-hashes into case-insensitive-safe components.
Date: Fri, 13 Oct 2017 18:12:14 +0000
Message-ID: <30290.rc144622813@nixpkgs.nixlore.dev>
In-Reply-To: <30290.patch.3ef3fc43a22f@nixpkgs.nixlore.dev>
References: <30290@nixpkgs.nixlore.dev> <30290.patch.3ef3fc43a22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30290#discussion_r144622813
X-GitHub-Login: Ericson2314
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

Should be a `nativeBuildInputs = [ pkgconfig ];`.
