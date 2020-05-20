From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Wed, 20 May 2020 14:15:39 +0000
Message-ID: <87853.rc428047924@nixpkgs.nixlore.dev>
In-Reply-To: <87853.rc428036664@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev> <87853.rc428036664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#discussion_r428047924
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

I actually see it as a feature if it does not update itself. It could be easy enough to add though:


```
VERSION=$(curl https://api.github.com/repos/editorconfig-checker/editorconfig-checker/releases/latest | jq -r '.name')
curl -O -L -C - https://github.com/editorconfig-checker/editorconfig-checker/releases/download/$VERSION/ec-linux-amd64.tar.gz && \
tar xzf ec-linux-amd64.tar.gz && \
./bin/ec-linux-amd64 -disable-indentation ${{ env.GIT_DIFF }}
```
