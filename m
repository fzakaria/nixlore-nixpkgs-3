From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Wed, 16 Aug 2017 14:52:31 +0000
Message-ID: <28304.rc133473108@nixpkgs.nixlore.dev>
In-Reply-To: <28304.rc133350115@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev> <28304.rc133350115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#discussion_r133473108
X-GitHub-Login: Ericson2314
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

@dezgeg There's still a notion of needing dependencies at build time or run time, and eventually `buildInputs` should not appear on the PATH at build-time to make this clear.
