From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 30 Sep 2026 12:21:08 +0000
Message-ID: <563493.rc4144488169@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#discussion_r4144488169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930122108.158om17A1XfGKt6NdPT2HiYcdREWS0EcEuh92H6YtrU@z>

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
> @@ -44,13 +48,40 @@ buildPythonPackage (finalAttrs: {
>      "crates/monty-python/Cargo.toml"
>    ];
>  
> +  # The bindings spawn `monty subprocess` workers, and upstream ships that
> +  # binary in a separate `pydantic-monty-runtime` wheel that the `pydantic-monty`
> +  # metapackage pulls in: https://github.com/pydantic/monty/tree/main/crates/monty-runtime

I think in case anyone depends on the package directly, we should separate it, but we can probably inherit most things from here including src and version.
