From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Wed, 20 May 2020 14:01:41 +0000
Message-ID: <87853.rc428036664@nixpkgs.nixlore.dev>
In-Reply-To: <87853.patch.a42190fc0785@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev> <87853.patch.a42190fc0785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#discussion_r428036664
X-GitHub-Login: Mic92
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

By the way, is this one faster?

```
VERSION="2.0.4"
OS="linux"
ARCH="amd64"
curl -O -L -C - https://github.com/editorconfig-checker/editorconfig-checker/releases/download/$VERSION/ec-$OS-$ARCH.tar.gz && \
tar xzf ec-$OS-$ARCH.tar.gz && \
./bin/ec-$OS-$ARCH -disable-indentation ${{ env.GIT_DIFF }}
```

I have not checked what the container actually adds as a benefit.
