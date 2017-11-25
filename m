From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Sat, 25 Nov 2017 14:45:13 +0000
Message-ID: <30975.rc153047325@nixpkgs.nixlore.dev>
In-Reply-To: <30975.rc149717415@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev> <30975.rc149717415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#discussion_r153047325
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/shell-builder.nix b/pkgs/build-support/shell-builder.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv }:
> +
> +# A special kind of derivation that is only meant to be consumed by the
> +# nix-shell.
> +{
> +  mergeInputs ? [], # a list of derivations whose inputs will be merged

How about `inputsFrom`? a list of derivations whose inputs will be made available to the environment
