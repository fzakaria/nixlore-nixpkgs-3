From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Wed, 20 May 2020 14:23:31 +0000
Message-ID: <87853.rc428054515@nixpkgs.nixlore.dev>
In-Reply-To: <87853.rc428036664@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev> <87853.rc428036664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#discussion_r428054515
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -0,0 +1,20 @@
> [...]
> +    steps:
> +    - uses: actions/checkout@master
> +    - uses: technote-space/get-diff-action@v1.2.8
> +    - name: fetch image
> +      run: docker pull mstruebing/editorconfig-checker
> +    - name: editorconfig check
> +      run: |
> +        docker run --volume="$PWD":/check mstruebing/editorconfig-checker ec \

> I actually see it as a feature if it does not update itself.

Yeah good point, sticking to a tag would be safer considering how busy this repo is.

I'll send a PR.
