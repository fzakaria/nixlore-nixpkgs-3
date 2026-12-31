From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librelane: 3.0.17 -> 3.1.1
Date: Thu, 31 Dec 2026 11:41:40 +0000
Message-ID: <609431.rc5108791822@nixpkgs.nixlore.dev>
In-Reply-To: <609431.patch.1c15efadbb3b@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev> <609431.patch.1c15efadbb3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431#discussion_r5108791822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231114140.2c7ix0Pd3XKWV-BqO5TIPwMlXCV4x4Dt2DnjnJ8Nj8s@z>

> diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-xWGzrN5k3pfUKC8nOaMCwWFU9Iu/bqSVemiB0b6RaLg=";
> +  };
> +
> +  # use nixpkgs' Tcl instead of the tcl submodule
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail '__file_dir__ / "tcl" / "generic" / "tcl.h"' 'Path("${lib.getDev tcl-9_1}/include/tcl.h")' \

```suggestion
      --replace-fail \
        '__file_dir__ / "tcl" / "generic" / "tcl.h"' \
        'Path("${lib.getDev tcl-9_1}/include/tcl.h")' \
```
nit (more readable).
Same for the others
