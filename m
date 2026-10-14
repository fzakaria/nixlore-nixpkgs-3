From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 14 Oct 2026 16:56:29 +0000
Message-ID: <563493.rc4273764017@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#discussion_r4273764017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014165629.pYJ2E-nN2R6P-bNL8UnUpZebGOxULlhfSgDf-mk4p_M@z>

> diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
> @@ -41,10 +41,12 @@ buildPythonPackage (finalAttrs: {
> [...]
>      pyjwt
> -  ];
> +  ]
> +  # Upstream asks for `mcp[cli]`, whose `mcp.server.fastmcp` only exists in mcp 1.x
> +  ++ mcp.optional-dependencies.cli;
>  
>    nativeCheckInputs = [
>      aioresponses

```suggestion
    aiointercept
```
