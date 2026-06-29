From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix{d,f,t}: migrate to by-name
Date: Mon, 29 Jun 2026 21:43:03 +0000
Message-ID: <534012.rc3494872136@nixpkgs.nixlore.dev>
In-Reply-To: <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev> <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012#discussion_r3494872136
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260629214303.X3VUVqVeTOwvmD3_BaHFCLRQLNtbQ93K-MYxwg4bo-M@z>

> diff --git a/pkgs/by-name/ni/nixd/package.nix b/pkgs/by-name/ni/nixd/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nix-community";
> +    repo = "nixd";
> +    tag = finalAttrs.version;
> +    hash = "sha256-S/E16Yf3Qh098qXxl0pimSy/5gkkd1n/Os6B9REWleg=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/nixd";

?????

Wouldn't just
```suggestion
  sourceRoot = "nixd";
```
work?
