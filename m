From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Thu, 28 Jun 2018 17:30:52 +0000
Message-ID: <42669.rc198923652@nixpkgs.nixlore.dev>
In-Reply-To: <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev> <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#discussion_r198923652
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,4 +175,51 @@ rec {
>                           else "<λ:{${showFnas}}>"
>      else abort "toPretty: should never happen (v = ${v})";
> 
> +  # PLIST handling
> +  toPLIST = {}: v: let
> +    pprExpr = ind: x: with builtins;

The `ppr` prefix is superfluous.
