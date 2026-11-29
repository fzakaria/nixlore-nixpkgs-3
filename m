From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sun, 29 Nov 2026 00:41:13 +0000
Message-ID: <555390.rc4729437854@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4729437854
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129004113.wVOCybDSC8xu6hY3QaSNPSR15rzdFWTuCn-8AcW1Btw@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,493 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 build/release/bun "$out/bin/bun"
> +    ln -s bun "$out/bin/bunx"
> +    installShellCompletion --cmd bun \
> +      --bash completions/bun.bash \
> +      --fish completions/bun.fish \
> +      --zsh completions/bun.zsh

`installShellCompletion` should be conditional on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`. For an example, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/es/espflash/package.nix?rgh-link-date=2026-11-16T03%3A19%3A20.000Z#L40.
