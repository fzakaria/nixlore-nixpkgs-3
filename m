From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 21 Dec 2026 19:25:52 +0000
Message-ID: <432632.rc5006662996@nixpkgs.nixlore.dev>
In-Reply-To: <432632.patch.df612d9a7353@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.patch.df612d9a7353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5006662996
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221192552.E4yXFWtBgW5c-pA9INVnicOVKWgRvSVJ_IvZp4Pcb28@z>

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -3,18 +3,28 @@
> [...]
>  
>    # On non-darwin, `mold` is the default linker, but it's broken on Darwin.
> +  mold-unwrapped,
>    withMold ? with stdenv.hostPlatform; isUnix && !isDarwin,
> +
> +  #passthru
> +  nix-update-script,
> +  python3,

```suggestion
  python3Packages,
```
