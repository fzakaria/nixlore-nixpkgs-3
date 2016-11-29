From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 16:28:56 +0000
Message-ID: <20780.c263620598@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263620598
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I was under the impression it's done :) No harm, feel free to push it to
master. Download seems to work fine on my machine for `pkgsi686Linux`.

Joachim Schiele <notifications@github.com> writes:

> you were to fast, here is the code you wanted to have:
>
> ```
>   platform = 
>     if stdenv.system == "i686-linux"
>       then "i686-unknown-linux-gnu"
>     else if stdenv.system == "x86_64-linux" 
>       then "x86_64-unknown-linux-gnu"
>     else abort "missing boostrap url for platform ${stdenv.system}";
>
>   bootstrapHash =
>     if stdenv.system == "i686-linux"
>       then "0c1ym0pr6j9ymskdqhsy0c3llky3s5azs9wls1h6spcisjfn9qc3"
>     else if stdenv.system == "x86_64-linux"
>       then "1hsvf1vj18fqxkqw8jhnwahhk2q5xcl5396czr034fphmp5n4haw"
>     else throw "missing boostrap hash for platform ${stdenv.system}";
> ```
>
> --
> You are receiving this because you modified the open/close state.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263617889

--
