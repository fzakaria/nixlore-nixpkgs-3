From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 13:06:19 +0000
Message-ID: <27045.rc125182960@nixpkgs.nixlore.dev>
In-Reply-To: <27045.patch.e8e57452f4a3@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.patch.e8e57452f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125182960
X-GitHub-Login: zimbatm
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

who can help resolve that TODO?
