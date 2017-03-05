From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 18:24:34 +0000
Message-ID: <23535.c284249119@nixpkgs.nixlore.dev>
In-Reply-To: <23535@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#issuecomment-284249119
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version uses
```
    preConfigure = ''
      export LDFLAGS="-L${pkgs.fftw.out}/lib -L${pkgs.fftwFloat.out}/lib
-L${pkgs.fftwLongDouble.out}/lib"
      export CFLAGS="-I${pkgs.fftw.dev}/include
-I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
    '';
```
On Sun, Mar 5, 2017 at 7:21 PM, Alexey Muranov <notifications@github.com>
wrote:

> *@alexeymuranov* commented on this pull request.
> ------------------------------
>
> In doc/languages-frameworks/python.md
> <https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104319731>:
>
> >
> -  LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
> -  CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
> -  '';
> +    # FIXME!
> +    LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
> +    CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
> +    '';
>
> There is no LDFLAGS in https://github.com/NixOS/
> nixpkgs/blob/master/pkgs/top-level/python-packages.nix
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104319731>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ACB872QoGieMkkQsangBIWINzsbM7ItLks5riv0fgaJpZM4MTeGV>
> .
>
