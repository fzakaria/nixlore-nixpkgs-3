From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behavior of `overridePythonAttrs` in `nix-shell`
Date: Sun, 10 May 2020 02:53:45 +0000
Message-ID: <87012.c626264958@nixpkgs.nixlore.dev>
In-Reply-To: <87012@nixpkgs.nixlore.dev>
References: <87012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87012#issuecomment-626264958
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A further investigation shows that this was due to the `postPatch` in `dask/default.nix` replaced the contents of `version.py`:

```nix
  postPatch = ''
    # versioneer hack to set version of github package
    echo "def get_versions(): return {'dirty': False, 'error': None, 'full-revisionid': None, 'version': '${version}'}" > dask/_version.py

    substituteInPlace setup.py \
      --replace "version=versioneer.get_version()," "version='${version}'," \
      --replace "cmdclass=versioneer.get_cmdclass()," ""
  '';
```

So this is a non-issue. Sorry to disturb.
