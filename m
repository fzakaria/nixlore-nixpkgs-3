From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 14 Oct 2026 16:44:43 +0000
Message-ID: <563493.rc4273641167@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#discussion_r4273641167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014164443.nsU7Mt5Yn3R81AFbaTc7FoEsr_Ufnmu8_vrpkbFO83g@z>

> diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
> @@ -34,6 +35,11 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    pythonRelaxDeps = true;
> +  pythonRemoveDeps = [
> +    # nixpkgs' pydantic-monty provides the `pydantic_monty` module as
> +    # `pydantic-monty-client`; `pydantic-monty` is only an upstream metapackage
> +    "pydantic-monty"
> +  ];

When we properly package pydantic-monty, then this is not required.
