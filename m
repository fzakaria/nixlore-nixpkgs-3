From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] man-db: use in-process zlib reader for faster decompression
Date: Tue, 08 Dec 2026 18:16:47 +0000
Message-ID: <599501.rc4845507282@nixpkgs.nixlore.dev>
In-Reply-To: <599501.rc4845257269@nixpkgs.nixlore.dev>
References: <599501@nixpkgs.nixlore.dev> <599501.rc4845257269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599501#discussion_r4845507282
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208181647.YxScHFXINv3J7jWty6Tm43QvsOSjLtgLaTk6sL5AV4c@z>

> diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
> @@ -21,7 +22,11 @@
>    pkg-config,
>    stdenv,
>    util-linuxMinimal,
> +  zlib,
>    zstd,
> +
> +  # Decompress gzipped man pages in-process instead of spawning gzip.
> +  withZlib ? true,

I added the option to preserve the old behavior just in case, but I don’t see a use case for disabling zlib either. I’ll drop withZlib and add zlib directly to buildInputs.
