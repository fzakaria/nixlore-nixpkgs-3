From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Sun, 19 Aug 2018 14:05:51 +0000
Message-ID: <45013.rc211104242@nixpkgs.nixlore.dev>
In-Reply-To: <45013.rc211097455@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.rc211097455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r211104242
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fflas-ffpack/default.nix b/pkgs/development/libraries/fflas-ffpack/default.nix
> @@ -1,28 +1,35 @@
> [...]
>    configureFlags = [
> -    "--with-blas-libs=-lopenblas"
> -    "--with-lapack-libs=-lopenblas"
> +    "--with-blas-libs=-l${blas.linkName}"
> +    "--with-lapack-libs=-l${blas.linkName}"
>    ] ++ stdenv.lib.optionals (!optimize) [
>      # disable SIMD instructions (which are enabled *when available* by default)
>      "--disable-sse"

 Never mind, I must've mis-read the github diff. I thought you removed a bunch of `--disable-X`.
