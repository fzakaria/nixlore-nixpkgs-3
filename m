From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Tue, 06 Feb 2018 18:16:16 +0000
Message-ID: <34663.rc166394599@nixpkgs.nixlore.dev>
In-Reply-To: <34663.patch.e2bf162f04b8@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev> <34663.patch.e2bf162f04b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#discussion_r166394599
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfuse/default.nix b/pkgs/tools/filesystems/squashfuse/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeBuildInputs = [ automake autoconf libtool pkgconfig];
> +  buildInputs = [ optLz4 optLzma optZlib optLzo optZstd fuse ];
> +
> +	# We can do it far better i guess, ignoring -with option
> +	# but it should be safer like that.
> +	# TODO: Improve writing nix expression mkWithLib.
> +  configureFlags = [

```nix
let compressionAlgorithmFlags =
      let mkFlag = libname:
        assert compressionAlgorithms ? libname; # your compression is not supported, see compressionAlgorithms
        "${libname}=${stdenv.lib.getLib compressionAlgorithms.libname}/lib";
      in stdenv.lib.map mkFlag compressionAlgorithmSupport;
```

(written from muscle memory, something along that line)
