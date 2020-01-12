From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sun, 12 Jan 2020 08:53:40 +0000
Message-ID: <75755.rc365567254@nixpkgs.nixlore.dev>
In-Reply-To: <75755.rc365566716@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.rc365566716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365567254
X-GitHub-Login: jbedo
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

Manta is not a python package, it is a c++ software with some supporting python code. They use python to manage the execution of the c++ core, i.e., the workflow, to allow computation on various types of computational resources (slurm/pbs clusters, cloud, direct, etc). The process is complicated and documented [here](https://github.com/Illumina/manta/blob/master/docs/userGuide/README.md#run-configuration-and-execution). I've verified complete execution on a non-trivial example.
