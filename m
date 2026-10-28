From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 16:52:59 +0000
Message-ID: <578640.rc4403525182@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.7b8bab4b5d77@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.7b8bab4b5d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4403525182
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028165259.EybvzUiGrgh-xzEyD52tdge31D9OHWG9UYmBnbwvo2U@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +  cacert,
> +  gitMinimal,
> +  lib,
> +  stdenv,
> +}:
> +
> +lib.fetchers.withNormalizedHash { } (
> +  {

Have you considered implementing this with `lib.extendMkDerivation`?

It's also up to you.
