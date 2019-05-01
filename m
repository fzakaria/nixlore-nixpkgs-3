From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitFastExport: (old) -> v190107
Date: Wed, 01 May 2019 16:57:17 +0000
Message-ID: <60653.rc280136363@nixpkgs.nixlore.dev>
In-Reply-To: <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
References: <60653@nixpkgs.nixlore.dev> <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60653#discussion_r280136363
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
> @@ -1,41 +1,42 @@
> [...]
> -    mv *.py $l
> -    for p in $out/bin/*.sh; do
> -      wrapProgram $p \
> -        --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}" \
> -        --prefix PATH : "$(dirname $(type -p python))":$l
> +    binPath=$out/bin
> +    libexecPath=$out/libexec/${pname}
> +    sitepackagesPath=$out/lib/python2.7/site-packages

```suggestion
    sitepackagesPath=$out/${mercurial.python.sitePackages}
```
