From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Fix splicing in the presence of evaluation errors
Date: Sat, 09 Dec 2017 20:17:16 +0000
Message-ID: <32521.rc155931377@nixpkgs.nixlore.dev>
In-Reply-To: <32521.patch.965cc5da574c@nixpkgs.nixlore.dev>
References: <32521@nixpkgs.nixlore.dev> <32521.patch.965cc5da574c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32521#discussion_r155931377
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -37,15 +37,18 @@ let
> [...]
>          # Get the set of outputs of a derivation
> -        getOutputs = value: lib.genAttrs
> -          (value.outputs or (lib.optional (value ? out) "out"))
> -          (output: value.${output});
> +        getOutputs = value0: let
> +            eval = builtins.tryEval value0;
> +            value = if eval.success then eval.value else {};
> +          in lib.genAttrs

This indentation does not follow rules that can reasonably be encoded in a pretty printer: either put the `let` above on a new line, or dedent the 5 lines below it by 2 spaces.
