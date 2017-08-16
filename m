From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Wed, 16 Aug 2017 03:04:17 +0000
Message-ID: <28304.rc133350115@nixpkgs.nixlore.dev>
In-Reply-To: <28304.patch.eeabf85780e7@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev> <28304.patch.eeabf85780e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#discussion_r133350115
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -59,11 +59,12 @@ in rec {
>    stageFun = step: last: {shell             ? "${bootstrapTools}/bin/bash",
>                            overrides         ? (self: super: {}),
>                            extraPreHook      ? "",
> +                          extraNativeBuildInputs,
>                            extraBuildInputs,

Isn't `extraBuildInputs` redundant? There's no cross compilation happening during the stdenv bootstrap stage anyway.
