From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Fix splicing, again
Date: Sun, 10 Dec 2017 21:52:47 +0000
Message-ID: <32547.rc155961601@nixpkgs.nixlore.dev>
In-Reply-To: <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
References: <32547@nixpkgs.nixlore.dev> <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32547#discussion_r155961601
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -37,23 +37,21 @@ let
> [...]
>        in
> -        # Certain *Cross derivations will fail assertions, but we need their
> -        # nativeDrv. We are assuming anything that fails to evaluate is an
> -        # attrset (including derivation) and thus can be unioned.
> -        if !(builtins.tryEval defaultValue).success then augmentedValue
>          # The derivation along with its outputs, which we recur
>          # on to splice them together.
>          else if lib.isDerivation defaultValue then augmentedValue

This `in else` won't evaluate!
