From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sun, 12 Jan 2020 01:41:55 +0000
Message-ID: <75755.rc365551876@nixpkgs.nixlore.dev>
In-Reply-To: <75755.rc365544270@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.rc365544270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365551876
X-GitHub-Login: jbedo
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

That's much cleaner, thanks! I couldn't get installCheckPhase to execute though even with installCheck set to true, so i left the patching in postFixup. Is this ok?
