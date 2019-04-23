From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwd: split ell to separate derivation, update iwd and ell
Date: Tue, 23 Apr 2019 04:22:23 +0000
Message-ID: <60058.c485638179@nixpkgs.nixlore.dev>
In-Reply-To: <60058@nixpkgs.nixlore.dev>
References: <60058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60058#issuecomment-485638179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 22 Apr 2019 20:05:35 -0700, Matthieu Coudron <notifications@github.com> wrote:
> teto commented on this pull request.
>
>
>
> > @@ -23,7 +18,8 @@ in stdenv.mkDerivation rec {
>    ];
>
>    buildInputs = [
> -    readline
> +    ell
> +    readline80
>
> wouldn't it be cleaner to do `callPackage { readline = readline80 }`

Yes! I don't know that there is a great reason for using latest
readline-- it was from something I was investigating that turned out
to be unrelated :).  I've pushed a commit changing this to simply
use the normal default readline (expecting to squash it during merge).

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/60058#pullrequestreview-229331655Non-text part: text/html
