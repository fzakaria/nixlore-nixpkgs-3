From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 14:46:21 +0000
Message-ID: <591796.rc4720746223@nixpkgs.nixlore.dev>
In-Reply-To: <591796.patch.9bed02fd11a9@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.patch.9bed02fd11a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4720746223
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127144621.0g6bEN45pnsHYSPq8QgaSTfAcUCW1yu2-Uo7VVh5iyk@z>

> diff --git a/pkgs/by-name/le/lean4lean/package.nix b/pkgs/by-name/le/lean4lean/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  isLibrary = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "digama0";
> +    repo = "lean4lean";
> +    rev = "23fd0341e823a332ce5df21a1897c8afcbf34471";
> +    hash = "sha256-uxhqjvkFDP+LCtczFqiiTqFQPfA1Q+V/O6p6xr3F2QI=";

```suggestion
    owner = "Kha";
    repo = "lean4lean";
    tag = "lean4-bundle-4.35";
    hash = "sha256-VTxvXgJrHeY4ZFRHuyCVFS+iMhTIgTn2h9CWK3BuA9k=";
```

Might need to be patched, see [here](https://github.com/stephen-huan/nixpkgs/blob/782eb94f144c13cefe9860258f9ca38ceeaf952f/pkgs/by-name/le/lean4lean/0001-fix-fix-build.patch).
