From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 00:57:10 +0000
Message-ID: <598757.rc4834360552@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4833377280@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4833377280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4834360552
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208005710.5ukdiiWwydcE9X5P3stkSzOtBwEIaB5MaFU5ROJNHi4@z>

> diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
> @@ -15,7 +16,19 @@ makeImpureTest {
> [...]
> +    opencl-cts.overrideAttrs
> +    (old: rec {
> +      version = "2026-10-21-00";
> +
> +      src = fetchFromGitHub {
> +        owner = "KhronosGroup";
> +        repo = "OpenCL-CTS";
> +        rev = "v${version}";

Duplicated a mistake in the source package: https://github.com/NixOS/nixpkgs/blob/dcd491bea01d0dcfd9113175d58f3fccfb470e25/pkgs/by-name/op/opencl-cts/package.nix#L21

I'll fix both.
