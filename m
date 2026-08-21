From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Fri, 21 Aug 2026 04:19:05 +0000
Message-ID: <371092.rc3827228769@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r3827228769
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260821041905.HTY0IqMnqnYr7OJ_Av9Mfyc5oO14J4HAmm-u1z4hkFY@z>

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -277,6 +281,11 @@ let
>        "--with-gnu-as"
>        "--without-gnu-ld"
>      ]
> +    ++ lib.optional (lib.elem targetPlatform.libc [
> +      # mlibc doesn't support libsanitizer yet. libsanitizer is fragile.
> +      "mlibc"
> +      "musl"
> +    ]) "--disable-libsanitizer"

Redundant

```diff
     ++ lib.optionals (hostIsTarget && targetPlatform.libc == "musl") [
-      "--disable-libsanitizer"
       "--disable-symvers"
```
