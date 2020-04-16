From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: use pytestCheckHook framework
Date: Thu, 16 Apr 2020 11:10:51 +0000
Message-ID: <85364.rc409474056@nixpkgs.nixlore.dev>
In-Reply-To: <85364.rc409452744@nixpkgs.nixlore.dev>
References: <85364@nixpkgs.nixlore.dev> <85364.rc409452744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85364#discussion_r409474056
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -38,15 +38,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
> -  checkPhase = ''
> -    pytest tests
> +  dontUseSetuptoolsCheck = true;
> +
> +  preCheck = ''
> +    export LC_ALL=C
> +    export HOME=$(mktemp -d)

The manual suggests `HOME=$(mkdir -d)`, but both can be found in nixpkgs.
However I introduced it before setting `dontUseSetuptoolsCheck = true;` when I hit the following error:
```
Can't create directory /homeless-shelter/.local/share/stig/histories: Permission denied
```
But with `dontUseSetuptoolsCheck = true;` it doesn't fail, so let's remove it I guess.
