From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Fri, 09 Feb 2018 09:12:08 +0000
Message-ID: <34663.rc167173362@nixpkgs.nixlore.dev>
In-Reply-To: <34663.rc166390030@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev> <34663.rc166390030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#discussion_r167173362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfuse/default.nix b/pkgs/tools/filesystems/squashfuse/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, fetchurl, automake, autoconf, libtool, fuse, pkgconfig, pcre,
> +
> +# Optional Dependencies
> +lz4 ? null, xz ? null, zlib ? null, lzo ? null, zstd ? null}:

Looks more complicated actually without significant gain. `squashfuse.override {zlib = null;}` is the standard way of disabling features. Also now nobody can now use the `compressionAlgorithmSupport` attribute in all-packages without colliding with this package.
