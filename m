From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Wed, 16 Aug 2017 16:49:51 +0000
Message-ID: <28304.rc133505312@nixpkgs.nixlore.dev>
In-Reply-To: <28304.rc133350115@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev> <28304.rc133350115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#discussion_r133505312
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

Also, instead of just setting `allowedRequisites` in the final stdenv, we'll have the opportunity to set it in intermediate derivations based just on  `buildInputs`/`propagatedBuildInputs`. This will make bootstrapping closure problems easier to debug, cc @copumpkin.
