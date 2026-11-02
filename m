From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Mon, 02 Nov 2026 04:41:07 +0000
Message-ID: <555390.rc4438963909@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4438963909
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102044107.JCwKCvwSepRvPPXOvlwEb9CVllWmix5leS7JVV-DZFI@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,483 @@
> [...]
> +    bootstrap
> +    installShellFiles
> +    cmake
> +    ninja
> +    go
> +    perl
> +    gitMinimal
> +    nasm

I believe `nasm` should be optional here and in this package's top-level inputs.

```
lib.optional hostPlatform.isx86_64 nasm
```
