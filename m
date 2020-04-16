From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: use pytestCheckHook framework
Date: Thu, 16 Apr 2020 10:31:48 +0000
Message-ID: <85364.rc409452744@nixpkgs.nixlore.dev>
In-Reply-To: <85364.patch.f384a0e173c7@nixpkgs.nixlore.dev>
References: <85364@nixpkgs.nixlore.dev> <85364.patch.f384a0e173c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85364#discussion_r409452744
X-GitHub-Login: Mic92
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

```suggestion
    export HOME=$TMPDIR
```
