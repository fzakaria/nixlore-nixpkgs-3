From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 16:52:59 +0000
Message-ID: <578640.rc4403525182@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4403525182
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028165259.0RfBfYQhkUMKZtW8WrRWVNImb44fc5-p0HkzHJu9JMM@z>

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
