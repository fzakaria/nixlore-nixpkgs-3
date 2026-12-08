From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: use in-process zlib reader for faster decompression
Date: Tue, 08 Dec 2026 17:57:51 +0000
Message-ID: <599501.rc4845257269@nixpkgs.nixlore.dev>
In-Reply-To: <599501.patch.837f041068f4@nixpkgs.nixlore.dev>
References: <599501@nixpkgs.nixlore.dev> <599501.patch.837f041068f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599501#discussion_r4845257269
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208175751.KExNI71wxJIINpj_afa0b8fsFRC0mAKGFA1SMjHBVmk@z>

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

Why not enable it by default always, without an option?
