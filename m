From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sun, 12 Jan 2020 21:37:36 +0000
Message-ID: <75755.rc365612755@nixpkgs.nixlore.dev>
In-Reply-To: <75755.rc365566716@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.rc365566716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365612755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/manta/default.nix b/pkgs/applications/science/biology/manta/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sed -i 's|/usr/bin/env python2|${python2}/bin/python|' $out/lib/python/makeRunScript.py
> +    sed -i 's|/usr/bin/env python|${python2}/bin/python|' $out/lib/python/pyflow/pyflow.py
> +    sed -i 's|/bin/bash|${stdenv.shell}|' $out/lib/python/pyflow/pyflowTaskWrapper.py
> +  '';
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    rm $out/lib/python/**/*.pyc
> +    PYTHONPATH=$out/lib/python:$PYTHONPATH python -c 'import makeRunScript'

the python scripts are more for utility, rahter than being consumed by other python packages
