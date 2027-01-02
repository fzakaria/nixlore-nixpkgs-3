From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 03:29:47 +0000
Message-ID: <519141.rc5120422570@nixpkgs.nixlore.dev>
In-Reply-To: <519141.rc5120157546@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.rc5120157546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120422570
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -8,17 +8,40 @@
> [...]
> +    ;
> +  inherit (lib.fetchers) withNormalizedHash proxyImpureEnvVars;
> +  inherit (lib.strings) sanitizeDerivationName;
> +
>    urlToName =
> +    let
> +      inherit (lib.sources) urlToName shortRev;
> +    in

Oh, I see. We can't put both of these higher because `urlToName` collides with this function's name. But `shortRev` can go higher.
