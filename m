From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Add support for custom nixpkgs argument
Date: Mon, 20 Apr 2020 06:29:16 +0000
Message-ID: <85570.rc411124871@nixpkgs.nixlore.dev>
In-Reply-To: <85570.rc411006936@nixpkgs.nixlore.dev>
References: <85570@nixpkgs.nixlore.dev> <85570.rc411006936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85570#discussion_r411124871
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-custom-pkgs.nix b/nixos/tests/containers-custom-pkgs.nix
> @@ -0,0 +1,42 @@
> +# Test for NixOS' container support.
> +
> +import ./make-test-python.nix ({ pkgs, lib, ...} : let
> +
> +  customPkgs = pkgs // {
> +    hello = pkgs.hello.overrideAttrs(old: {

I didn't want to have to import packages one more time.
