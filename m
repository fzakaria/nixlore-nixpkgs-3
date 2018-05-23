From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin stdenv: Properly compose overrides
Date: Wed, 23 May 2018 14:55:10 +0000
Message-ID: <40992.rc190280058@nixpkgs.nixlore.dev>
In-Reply-To: <40992.patch.f567a851a15d@nixpkgs.nixlore.dev>
References: <40992@nixpkgs.nixlore.dev> <40992.patch.f567a851a15d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40992#discussion_r190280058
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -386,16 +386,15 @@ in rec {
> [...]
> +      clang = cc;
> +      llvmPackages = super.llvmPackages // { clang = cc; };
> +      inherit cc;
>  
> -        darwin = super.darwin // {
> -          xnu = super.darwin.xnu.override { python = super.python.override { configd = null; }; };
> -        };
> +      darwin = super.darwin // {

The persistent `darwin` overrides were being clobbered before, hence the mass rebuild. I'm going to merge this, but we should double check that none of them depend on bootstrap tools.
