From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Tue, 06 Feb 2018 18:01:18 +0000
Message-ID: <34663.rc166390030@nixpkgs.nixlore.dev>
In-Reply-To: <34663.patch.e2bf162f04b8@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev> <34663.patch.e2bf162f04b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#discussion_r166390030
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfuse/default.nix b/pkgs/tools/filesystems/squashfuse/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, fetchurl, automake, autoconf, libtool, fuse, pkgconfig, pcre,
> +
> +# Optional Dependencies
> +lz4 ? null, xz ? null, zlib ? null, lzo ? null, zstd ? null}:

I’d change that to a list of supported compression algorithms

```
lz4, xz, zlib, lzo, zstd,
compressionAlgorithmSupport ? [ "lz4" "lzma" "zlib" "lzo" "zstd" ]`
```
