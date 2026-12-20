From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: fix build on x86_64-netbsd
Date: Sun, 20 Dec 2026 01:54:25 +0000
Message-ID: <602357.rc4990914468@nixpkgs.nixlore.dev>
In-Reply-To: <602357.patch.8c5120ff6425@nixpkgs.nixlore.dev>
References: <602357@nixpkgs.nixlore.dev> <602357.patch.8c5120ff6425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602357#discussion_r4990914468
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -125,9 +125,16 @@ lib.warnIf (withDocs != null)
> [...]
> +        (
> +          stdenv.hostPlatform.libc == "musl"
> +          # xsize.h:38:23: error: unknown type name '_GL_INLINE'
> +          || stdenv.hostPlatform.isNetBSD
> +        )
> +        [
> +          "--disable-nls"
> +        ]

```suggestion
    ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
      "--disable-nls"
    ]
```
