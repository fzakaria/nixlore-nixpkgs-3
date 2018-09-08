From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Sat, 08 Sep 2018 08:57:45 +0000
Message-ID: <46346.rc216125379@nixpkgs.nixlore.dev>
In-Reply-To: <46346.patch.277db37b1586@nixpkgs.nixlore.dev>
References: <46346@nixpkgs.nixlore.dev> <46346.patch.277db37b1586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346#discussion_r216125379
X-GitHub-Login: Mic92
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

Maybe a patch for this one? Otherwise it is hard to see, if this file needs an update or not (if new tests are added or fail in the sandbox).
