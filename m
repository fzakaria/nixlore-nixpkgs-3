From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Mon, 21 Dec 2026 23:15:41 +0000
Message-ID: <605735.rc5009302349@nixpkgs.nixlore.dev>
In-Reply-To: <605735.r6450233572@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev> <605735.r6450233572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#discussion_r5009302349
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231541.Ajqe0jScqDUnDqBVO_J9KClKGmq7acPJ4ov_x5MoxAk@z>

> diff --git a/pkgs/development/python-modules/kicad-sch-api/default.nix b/pkgs/development/python-modules/kicad-sch-api/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    inherit (finalAttrs) version;
> +    hash = "sha256-8AH6/98XRdelLpBja+K8SuNGOQlJH/+fnUD+H3hC024=";
> +  };
> +
> +  # Besides the library, the distribution installs a generically named
> +  # top-level mcp_server module, which would collide in a Python environment
> +  # and needs fastmcp, which is broken since mcp 2.
> +  postPatch = ''

`kicad-sch-mcp` command fails.
I got "No module named 'mcp_server'"

```text
$ kicad-sch-mcp --help
ModuleNotFoundError: No module named 'mcp_server'

$ kicad-sch-api --help
ImportError: cannot import name 'main' from 'kicad_sch_api.cli'
```
