From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 03:18:30 +0000
Message-ID: <519141.rc5120383227@nixpkgs.nixlore.dev>
In-Reply-To: <519141.rc5120157546@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.rc5120157546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120383227
X-GitHub-Login: winterqt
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

Yeah, but this notably is an *exception* to you over-inheriting? Like. I'm asking about yanking these higher, with the rest of them. (Hopefully that question makes sense.)
