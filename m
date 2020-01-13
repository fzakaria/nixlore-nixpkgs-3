From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral: unstable 2019-08-30 -> 817, olm: cmake+clean
Date: Mon, 13 Jan 2020 03:48:59 +0000
Message-ID: <76767.c573498619@nixpkgs.nixlore.dev>
In-Reply-To: <76767@nixpkgs.nixlore.dev>
References: <76767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76767#issuecomment-573498619
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 12 Jan 2020 17:03:39 -0800, Cole Mickens <notifications@github.com> wrote:
> colemickens requested changes on this pull request.
>
> Might be nice to have this squashed a bit more, also.

Done!

>
> And thanks! I've been trying my hand at this a few times and had concluded olm needed help that I wasn't prepared to give it. :)
>
> >    pname = "spectral";
> -  version = "unstable-2019-08-30";
> +  version = "817";
>
>    src = fetchgit {
>      url = "https://gitlab.com/b0/spectral.git";
>
> update url, org is now spectral-im

Included, thanks!

Updated homepage too, https://spectral.im .

>
> >
>    src = fetchgit {
>      url = "https://gitlab.com/b0/spectral.git";
> -    rev = "23237d0cb27a0b15c8e81c0e2311cc897302e6ba";
> -    sha256 = "11jfq97fa90r8wrahb6aasvmi7k7hr61lqgnbknsr9akn4wgvrh8";
> +    rev = "refs/tags/${version}";
>
> ```
> fatal: empty string is not a valid pathspec. please use . instead if you meant to match all paths
> Unable to checkout refs/tags/ref/tags/817 from https://gitlab.com/spectral-im/spectral.git.
> ```
Strange I didn't see this, dunno.

Switched to `rev=version;` hopefully that fixes things.

>
>
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/76767#pullrequestreview-341613426Non-text part: text/html
