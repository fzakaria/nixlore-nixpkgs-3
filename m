From: "jsaladev" <jsaladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH is not available in environment when using python.buildEnv or python.withPackages
Date: Sun, 03 Sep 2023 15:50:52 +0000
Message-ID: <61144.c1704339861@nixpkgs.nixlore.dev>
In-Reply-To: <61144@nixpkgs.nixlore.dev>
References: <61144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61144#issuecomment-1704339861
X-GitHub-Login: jsaladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is still looking at this, `PYTHONPATH` is not modified instead there is a separate `NIX_PYTHONPATH` environment variable containing all of the packages that need to be loaded with the environment, these packages are loaded by `sitecustomize.py` [code](https://github.com/NixOS/nixpkgs/blob/5f16b90e986bc5ae0c0fdaf1ccdbe100bdce6008/pkgs/development/interpreters/python/sitecustomize.py#L22), you can read more about it [here](https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-520805415)
