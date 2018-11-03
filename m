From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.5 -> 1.6 (!!!!)
Date: Sat, 03 Nov 2018 00:11:13 +0000
Message-ID: <49649.c435543565@nixpkgs.nixlore.dev>
In-Reply-To: <49649@nixpkgs.nixlore.dev>
References: <49649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49649#issuecomment-435543565
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 02 Nov 2018 16:06:57 -0700, Profpatsch <notifications@github.com> wrote:
> Profpatsch requested changes on this pull request.
>
> The bin changes should be reverted, the rationale is somewhere in the manual.
>
> >    };
>
> -  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
> +  outputs = [ "out" "doc" "man" "dev" "lib" ];
>
> `bin` should be the first output, the original was as intended.
>
> >
>    doInstallCheck = true;
>    installCheckTarget = "check";
>
>    postInstallCheck = ''
> -    $bin/bin/jq --help >/dev/null
> +    $out/bin/jq --help >/dev/null
>
> As above, this should stay `bin`.

I thought I remembered there being a reason
but didn't think to check the manual, whoops.

Will refresh without these two changes shortly.

>
> >
>    buildInputs = [ oniguruma ];
>
> -  patches = [
> -    (fetchpatch {
> -      name = "CVE-2015-8863.patch";
> -      url = https://github.com/stedolan/jq/commit/8eb1367ca44e772963e704a700ef72ae2e12babd.diff;
> -      sha256 = "18bjanzvklfzlzzd690y88725l7iwl4f6wnr429na5pfmircbpvh";
> -    })
> -    (fetchpatch {
> -      name = "CVE-2016-4074.patch";
> -      url = https://patch-diff.githubusercontent.com/raw/stedolan/jq/pull/1214.diff;
> -      sha256 = "1w8bapnyp56di6p9casbfczfn8258rw0z16grydavdjddfm280l9";
> -    })
> -  ]
> -    ++ stdenv.lib.optional stdenv.isDarwin ./darwin-strptime-test.patch;
>
> Are you sure these patches can just be removed for 1.6?

I didn't thoroughly investigate but they both are from upstream
and seem merged (and not reverted) so I'd say it's safe.

The Darwin patch I mention in the PR text, or I meant to :).

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49649#pullrequestreview-171298397Non-text part: text/html
