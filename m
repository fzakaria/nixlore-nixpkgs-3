From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 30 Sep 2026 12:20:09 +0000
Message-ID: <563493.rc4144480165@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#discussion_r4144480165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930122009.fMby0YQqDA10aR8izWbwoOybSUxDqwSrgWqBEGr4mps@z>

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
> @@ -11,11 +11,15 @@
> [...]
>  
>  buildPythonPackage (finalAttrs: {
> -  pname = "pydantic-monty";
> -  version = "0.0.17";
> +  # Since 0.0.20 the bindings ship as `pydantic-monty-client`; `pydantic-monty`
> +  # itself is only a metapackage pairing them with `pydantic-monty-runtime`,
> +  # whose `monty` binary `postInstall` puts in `$out/bin` below
> +  pname = "pydantic-monty-client";

The attr and pname should match.
