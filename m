From: "vessd" <vessd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Mon, 16 Nov 2026 09:57:08 +0000
Message-ID: <556629.rc4584248510@nixpkgs.nixlore.dev>
In-Reply-To: <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev> <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#discussion_r4584248510
X-GitHub-Login: vessd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116095708.G5Y_jL1EpRECbWGXOCbIOgW1Fu7boDNhUZHjooZrDn8@z>

> diff --git a/pkgs/by-name/ki/kimi-code/package.nix b/pkgs/by-name/ki/kimi-code/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ripgrep,
> +  versionCheckHook,
> +}:
> +
> +let
> +  pnpm = pnpm_10;
> +in
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
