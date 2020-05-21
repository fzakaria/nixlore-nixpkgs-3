From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 21 May 2020 12:32:31 +0000
Message-ID: <88488.rc428623055@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#discussion_r428623055
X-GitHub-Login: Mic92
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

According to the manual https://nixos.org/nixpkgs/manual/#chap-contributing we build it with `nix-build ./doc`. However it also says that `make -C doc debug` might come in handy in case there are errors.
