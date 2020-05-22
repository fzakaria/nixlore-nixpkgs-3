From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Fri, 22 May 2020 01:53:20 +0000
Message-ID: <88488.rc429003327@nixpkgs.nixlore.dev>
In-Reply-To: <88488.rc428623055@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev> <88488.rc428623055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#discussion_r429003327
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual.yml b/.github/workflows/manual.yml
> @@ -0,0 +1,40 @@
> [...]
> +        id: git_diff
> +        with:
> +          PREFIX_FILTER: doc
> +      - uses: cachix/install-nix-action@v8
> +        if: steps.git_diff.outputs.diff
> +      - name: build nixpkgs manual
> +        if: steps.git_diff.outputs.diff
> +        run: nix-shell doc/shell.nix --run 'make -C doc'

I hadn't noticed that `ofborg` is running [instantiate](https://github.com/NixOS/ofborg/blob/released/ofborg/src/tasks/eval/nixpkgs.rs#L480-L502) for the manuals, `nixpkgs` has `pkgs/top-level/release.nix -A manual`.
