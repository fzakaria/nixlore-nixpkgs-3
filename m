From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 13 Aug 2019 18:10:38 +0000
Message-ID: <65724.rc313539378@nixpkgs.nixlore.dev>
In-Reply-To: <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r313539378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    export installFlags="PYTHONPATH=$PYTHONPATH:$out/${pythonPackages.python.sitePackages}"
> +  '' + lib.optionalString (!pythonSupport) ''
> +    export installFlags="PYTHON=disable"
> +  '';
> +
> +  # Don't use buildRustPackage phases, only use it for rust deps setup
> +  configurePhase = null;
> +  buildPhase = null;

you will probably want to use the `doXXX` options instead
```suggestion
  doBuild = false;
```
