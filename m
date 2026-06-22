From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix{d,f,t}: migrate to by-name
Date: Mon, 22 Jun 2026 02:20:21 +0000
Message-ID: <534012.rc3449487110@nixpkgs.nixlore.dev>
In-Reply-To: <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev> <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012#discussion_r3449487110
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260622022021.WBixH7DSzuxX_q11QWxU7YAoJysTwUS_OEKt4VT_sM8@z>

> diff --git a/pkgs/by-name/ni/nixf/package.nix b/pkgs/by-name/ni/nixf/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "2.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nix-community";
> +    repo = "nixd";
> +    tag = finalAttrs.version;
> +    hash = "sha256-S/E16Yf3Qh098qXxl0pimSy/5gkkd1n/Os6B9REWleg=";
> +  };

```suggestion
  inherit (nixd) version src;
```
