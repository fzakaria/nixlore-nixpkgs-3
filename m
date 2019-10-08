From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 4.1.0 -> 5.0.0
Date: Tue, 08 Oct 2019 15:48:51 +0000
Message-ID: <70721.rc332591787@nixpkgs.nixlore.dev>
In-Reply-To: <70721.patch.1667fe232f56@nixpkgs.nixlore.dev>
References: <70721@nixpkgs.nixlore.dev> <70721.patch.1667fe232f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70721#discussion_r332591787
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
> @@ -1,40 +1,66 @@
> [...]
>    checkPhase = ''
>      export PATH=$PATH:$out/bin
>      export HOME=$TMPDIR # fix tests failing in sandbox due to "/homeless-shelter"
>  
> -    # setuptools do not get propagated into the tox call (cannot import setuptools)
> -    rm testing/test_test.py
> +    # test_pypi_index_attributes: tries to connect to upstream pypi
> +    # test_test: setuptools do not get propagated into the tox call (cannot import setuptools), also no detox

```suggestion
    # test_test: setuptools does not get propagated into the tox call (cannot import setuptools), also no detox
```
