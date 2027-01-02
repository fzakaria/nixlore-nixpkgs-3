From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 02:19:17 +0000
Message-ID: <519141.rc5120157546@nixpkgs.nixlore.dev>
In-Reply-To: <519141.patch.bc83813710c1@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.patch.bc83813710c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120157546
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102021917.ZYbFw79tZt1SwRcsjFxhWXdqHT2wkS3x6C3kPMkigOY@z>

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

Out of curiosity: what's your heuristic for putting them at the attr level? It doesn't appear to be as simple as "it's only used within one attr," as `fakeHash` is only used in `extendDrvArgs`.

(I'm fine with this, just curious!)
