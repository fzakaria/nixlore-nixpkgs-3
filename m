From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 12:21:57 +0000
Message-ID: <31080.c341091584@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341091584
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej

> However, embedded file names are necessary for a lot of things, such as displaying source code in the backtraces and finding resources near files. 

Hm. I've never seen these embedded names in callstacks. Those refer to build-time files, which don't even belong to `/nix/store`, essentially dangling links.

This is more of reproducibility. Hydra-built packages and locally-built should result into same derivation. .pyc files from Hydra contain `/build...` references, .pyc files locally contain `/tmp/nix-build-...` references.

> How does python use these filenames in .pyc files?

I don't know, haven't investigated that deep.

> The only issue is with __init__.py files of namespace packages, which is solved by ignoreCollisions = true

Actually, what I tried was to remove the `ignoreCollisions = true` here. Also, `python.withPackages` doesn't offer this parameter, but still suffers (see example in the OP post)

BTW, now I think my patch for backports is a good compromise. I should insert that `postFixup` phase into every backports package to mitigate collision for `__init_.py` (not .pyc) file.
