From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:13:45 +0000
Message-ID: <85827.rc551080749@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.acdd2ce33ae9@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.acdd2ce33ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551080749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -0,0 +1,77 @@
> [...]
> +  inherit doCheck;
> +  checkInputs = [ bats ];
> +  RESHOLVE_PATH = "${stdenv.lib.makeBinPath resolveTimeDeps}";
> +
> +  # explicit interpreter for test suite; maybe some better way...
> +  INTERP = "${bash}/bin/bash";
> +  checkPhase = ''
> +    PATH=$out/bin:$PATH

```suggestion
  
  checkPhase = ''
    # explicit interpreter for test suite
    export INTERP="${bash}/bin/bash";
    export PATH=$out/bin:$PATH
```
