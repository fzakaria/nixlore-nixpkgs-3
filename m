From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Fri, 17 Aug 2018 10:26:52 +0000
Message-ID: <45013.rc210868536@nixpkgs.nixlore.dev>
In-Reply-To: <45013.patch.8374400cecdc@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.patch.8374400cecdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r210868536
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fflas-ffpack/default.nix b/pkgs/development/libraries/fflas-ffpack/default.nix
> @@ -1,28 +1,35 @@
> [...]
> -  buildInputs = [ givaro openblas];
> +
> +  buildInputs = [ givaro blas ];
> +
>    configureFlags = [
> -    "--with-blas-libs=-lopenblas"
> -    "--with-lapack-libs=-lopenblas"
> +    "--with-blas-libs=-l${blas.passthru.linkName}"

Not 100% sure on this but you should be able to just do `blas.linkName`.
