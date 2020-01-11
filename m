From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sat, 11 Jan 2020 22:00:31 +0000
Message-ID: <75755.rc365544270@nixpkgs.nixlore.dev>
In-Reply-To: <75755.patch.ffa5aa7d510d@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.patch.ffa5aa7d510d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365544270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/manta/default.nix b/pkgs/applications/science/biology/manta/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    popd
> +    pushd $out/lib/python/pyflow
> +    sed -i 's|#!/usr/bin/env python|#!${python2}/bin/python|' pyflow.py
> +    sed -i 's|/bin/bash|${stdenv.shell}|' pyflowTaskWrapper.py
> +    rm pyflowTaskWrapper.pyc pyflow.pyc
> +    echo "import pyflowTaskWrapper" | python2
> +    echo "import pyflow" | python2
> +    popd

I think what you were intending to do was:

```
  postPatch = ''
    sed -i 's|/bin/bash|${stdenv.shell}|' lib/python/pyflow/pyflowTaskWrapper.py
  '';
  installCheck = true;
  installCheckPhase = ''
    rm $out/lib/python/**/*.pyc
    PYTHONPATH=$out/lib/python:$PYTHONPATH python -c 'import makeRunScript'
    PYTHONPATH=$out/lib/python/pyflow:$PYTHONPATH python -c 'import pyflowTaskWrapper; import pyflow'
  '';
```
