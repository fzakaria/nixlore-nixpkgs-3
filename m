From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 20:33:16 +0000
Message-ID: <27045.rc125191882@nixpkgs.nixlore.dev>
In-Reply-To: <27045.rc125182960@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.rc125182960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125191882
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -343,37 +148,48 @@ let
> [...]
> +    in
> +
> +      lib.addPassthru
> +        (derivation (lib.addMetaChecks
> +          {
> +            inherit config meta derivationArg;
> +            mkDerivationArg = attrs;
> +            platform = system; # TODO: cross-compilation?

Stdenv is like a compiler in that that the target platform of the stdenv is the host platform of things made with it's `mkDerivation`. I'm going to make that less horribly confusing with a refactor following this.
