From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Fix splicing, again
Date: Sun, 10 Dec 2017 21:55:43 +0000
Message-ID: <32547.rc155961667@nixpkgs.nixlore.dev>
In-Reply-To: <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
References: <32547@nixpkgs.nixlore.dev> <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32547#discussion_r155961667
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -37,26 +37,25 @@ let
> [...]
> -        in getOutputs (if eval.success then eval.value else {});
> +          inherit (builtins.tryEval value0) success value;
> +        in tryGetOutputs (lib.optionalAttrs success value)
>          getOutputs = value: lib.genAttrs
>            (value.outputs or (lib.optional (value ? out) "out"))
>            (output: value.${output});
>        in
> -        # Certain *Cross derivations will fail assertions, but we need their

This old branch was silly. If `defaultValue` diverges, `augmentedValue` will too.
