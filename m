From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Tue, 05 Feb 2019 14:04:12 +0000
Message-ID: <53515.c460648695@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-460648695
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are reordered because the popularity weights change.

> On Feb 5, 2019, at 08:54, Limbo Peng <notifications@github.com> wrote:
>
> Guess: the problem may reside in referencesByPopularity.
>
> With the following expression:
>
> {
>   nixpkgs ? import <nixpkgs> {}
> }:
>
> with nixpkgs;
>
> let
>   content = symlinkJoin {
>     name = "xx";
>     paths = [
>       bashInteractive
>       curl
>       python37
>     ];
>   };
>
>   closure = writeText "closure" "${content}";
> in referencesByPopularity closure
> If I add python37Packages.pip and python37Packages.setuptools to paths, we can get the diff as below:
>
> --- before     2019-02-05 21:43:37.000000000 +0800
> +++ after     2019-02-05 21:43:41.000000000 +0800
> @@ -1,23 +1,25 @@
>  /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27
>  /nix/store/5dphwv1xs46n0qbhynny2lbhmx4xh1fc-zlib-1.2.11
> -/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23
>  /nix/store/mi5krns5p204a3rdn1rj4ajnbqn2809i-ncurses-6.1-20181027
> +/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23
>  /nix/store/kimqdijh6r0p8d6if8xacnijl2y4ngw5-openssl-1.0.2q
> -/nix/store/s5xxfanirj8qya8aly5wwdr7b1v1bbm9-keyutils-1.6-lib
> -/nix/store/hia576lm5gb8djx8pbm2lgi3q6c0kdyn-libkrb5-1.15.2
> -/nix/store/ji88gwzzif3l2nplg94a615j9krh4l8m-libssh2-1.8.0
> -/nix/store/447z0cjmylc3ija9b20xvvwrwkhn8nhh-nghttp2-1.35.1-lib
>  /nix/store/cvjhg4cha0yh7gi2sxf31wk3h5y1s68n-bzip2-1.0.6.0.1
> -/nix/store/7a19dg5dczka2yv0ai618dznvi0r6563-curl-7.63.0
>  /nix/store/hqmmss40v9iqpwpmv9bgfb1kz9gaxp3z-expat-2.2.6
>  /nix/store/8i618nqrx7q6zphbnn9gpkg9k3cv7iq1-gdbm-1.18.1
>  /nix/store/qwmw5ddw8lk2pz4fy3irp87vj1cawvjh-libffi-3.2.1
>  /nix/store/ycg4d6l6kinq7xkf687ddfvddjiwnwsr-readline-6.3p08
> -/nix/store/1f4cikmcp49zs9xsl3h7km9j0var9jhx-readline-7.0p5
>  /nix/store/qpa2x9g7xhmhfd12z8lrb830zidbw1b0-sqlite-3.26.0
>  /nix/store/bfnknhn58j0z8sdi1980y1rbmcw61v73-xz-5.2.4
> +/nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2
> +/nix/store/s5xxfanirj8qya8aly5wwdr7b1v1bbm9-keyutils-1.6-lib
> +/nix/store/hia576lm5gb8djx8pbm2lgi3q6c0kdyn-libkrb5-1.15.2
> +/nix/store/ji88gwzzif3l2nplg94a615j9krh4l8m-libssh2-1.8.0
> +/nix/store/447z0cjmylc3ija9b20xvvwrwkhn8nhh-nghttp2-1.35.1-lib
> +/nix/store/x54cj2603lvj6y5fmpkg7x0hvad8kp85-python3.7-setuptools-40.6.2
> +/nix/store/7a19dg5dczka2yv0ai618dznvi0r6563-curl-7.63.0
> +/nix/store/1f4cikmcp49zs9xsl3h7km9j0var9jhx-readline-7.0p5
>  /nix/store/00aqq7zm73ca5rck3k4yf4z339lxzy2w-bash-interactive-4.4-p23
>  /nix/store/k9c8xfqp467nk1b2ijagqsvczx0v1dq7-curl-7.63.0-bin
> -/nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2
> -/nix/store/6vkjbkzfhi0znhj7bvihfcg2a3j324ny-xx
> -/nix/store/bb84sazs3429sjnbvq203586k14sg71h-closure
> +/nix/store/qmd9d1f419lxkg0mr2wdg7cv1y8h31fm-python3.7-pip-18.1
> +/nix/store/2psfxz41m4fc7zw3sj1yzm7424r5h463-xx
> +/nix/store/p374d8a6hb19i3a9hv0aymm4mba8h5nw-closure
> At the very least, /nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23 should not be reordered after I add these two paths.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
