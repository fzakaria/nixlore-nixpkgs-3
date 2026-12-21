From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 21 Dec 2026 04:14:29 +0000
Message-ID: <598263.rc4996902074@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.0e25cf14a849@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.0e25cf14a849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4996902074
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221041429.PE9zo6kFqMDWTHZWAAbJ-n0VndGtDF-9zd2FFhmOXx0@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,230 @@
> [...]
> +    };
> +  });
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "fido2-manage";
> +  version = fido2ManSrc.tag;
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
This is set by default.
https://github.com/NixOS/nixpkgs/blob/76c2e268928a78ab47a148f6838c518b222b8aa3/pkgs/build-support/rust/build-rust-package/default.nix#L171
