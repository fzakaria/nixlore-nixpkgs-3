From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Sat, 08 Sep 2018 10:35:02 +0000
Message-ID: <46346.rc216127227@nixpkgs.nixlore.dev>
In-Reply-To: <46346.rc216125379@nixpkgs.nixlore.dev>
References: <46346@nixpkgs.nixlore.dev> <46346.rc216125379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346#discussion_r216127227
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -16,6 +16,18 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace tests/unit-utils-io.c --replace "| O_DIRECT" ""
> +
> +    # Disable 4 test cases that still fail in a sandbox
> +    substituteInPlace tests/blockwise-compat \
> +      --replace 'RUN "F" $1 read_buffer $((BSIZE-1))' "" \
> +      --replace 'RUN "F" $1 read_buffer $((BSIZE+1))' "" \
> +      --replace 'RUN "F" $1 write_buffer $((BSIZE-1))' "" \
> +      --replace 'RUN "F" $1 write_buffer $((BSIZE+1))' ""

done.
