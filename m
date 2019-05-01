From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitFastExport: (old) -> v190107
Date: Wed, 01 May 2019 16:56:48 +0000
Message-ID: <60653.rc280136217@nixpkgs.nixlore.dev>
In-Reply-To: <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
References: <60653@nixpkgs.nixlore.dev> <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60653#discussion_r280136217
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
> @@ -1,41 +1,42 @@
> [...]
> +    mv hg-fast-export.sh hg-reset.sh $binPath
> +    mv hg-fast-export.py hg-reset.py $libexecPath
> +    mv hg2git.py pluginloader plugins $sitepackagesPath
> +
> +    for script in $out/bin/*.sh; do
> +      wrapProgram $script \
> +        --prefix PATH : "${mercurial.python}/bin":$libexec \
> +        --prefix PYTHONPATH : "${mercurial}/lib/python2.7/site-packages":$sitepackagesPath

```suggestion
        --prefix PYTHONPATH : "${mercurial}/${mercurial.python.sitePackages}":$sitepackagesPath
```
