From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rund: init at version 1.0.0
Date: Sat, 06 Apr 2019 04:37:03 +0000
Message-ID: <59047.rc272783653@nixpkgs.nixlore.dev>
In-Reply-To: <59047.patch.e718f2ebefe6@nixpkgs.nixlore.dev>
References: <59047@nixpkgs.nixlore.dev> <59047.patch.e718f2ebefe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59047#discussion_r272783653
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rund/default.nix b/pkgs/development/tools/rund/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      sha256 = "10x6f1nn294r5qnpacrpcbp348dndz5fv4nz6ih55c61ckpkvgcf";
> +  };
> +
> +  buildInputs = [ dcompiler ];
> +  buildPhase = ''
> +    for candidate in dmd ldmd2 gdmd; do
> +      echo Checking for DCompiler $candidate ...
> +      dc=$(${which}/bin/which $candidate || echo "")

```suggestion
      dc=$(type -P $candidate || echo "")
```
