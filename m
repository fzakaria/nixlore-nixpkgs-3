From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Wed, 08 Nov 2017 16:16:28 +0000
Message-ID: <30975.rc149717415@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#discussion_r149717415
X-GitHub-Login: edolstra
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

This does not explain what it means for an input to be "merged". (And it's not clear to me from your description.)

Also, linguistically, `mergeInputs` sounds like a Boolean variable, i.e. whether or not to merge inputs, not "list of things to be merged".
