From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sun, 12 Jan 2020 02:14:46 +0000
Message-ID: <75755.rc365552874@nixpkgs.nixlore.dev>
In-Reply-To: <75755.rc365544270@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.rc365544270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365552874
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

`doInstallCheck = true;` is the correct attribute. I was tired :)
