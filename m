From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.14.2
Date: Sat, 12 Dec 2026 19:50:08 +0000
Message-ID: <492506.rc4900290343@nixpkgs.nixlore.dev>
In-Reply-To: <492506.patch.5274c64b4fbe@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev> <492506.patch.5274c64b4fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#discussion_r4900290343
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212195008.Wtq8724iX5DLeouQkPrlXS08o_IsWW0OqagvPHcaHSw@z>

> diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
> @@ -74,14 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    abseil-cpp
>      crc32c
>      (curl.override { inherit openssl; })
>      grpc
> +    gtest

I find it strange that gbenchmark and gtest are in (propagated-)buildInputs. I would expect them only in e.g. checkInputs.
