From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: buildPyPIPackage and generated data
Date: Thu, 27 Oct 2016 10:16:32 +0000
Message-ID: <16005.rc85307315@nixpkgs.nixlore.dev>
In-Reply-To: <16005.patch.a45685ee60fa@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev> <16005.patch.a45685ee60fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005#discussion_r85307315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/buildpypi.nix b/pkgs/development/interpreters/python/buildpypi.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  data = import (pypi-src) {inherit name;};
> +
> +  # Whether to actually use PyPI
> +  pypi = !(builtins.hasAttr "src" attrs || builtins.hasAttr "srcs" attrs);
> +
> +  # Use Meta data from PyPI
> +  pypimeta = if pypi then data.meta else {};

This is also pretty cool.
