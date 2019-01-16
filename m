From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Wed, 16 Jan 2019 07:59:18 +0000
Message-ID: <39356.c454686020@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-454686020
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Same problem with the prebuilt versions.
```console
$ nix-shell --pure -p 'pythonInterpreters.pypy27_prebuilt.withPackages (ps: [ps.setuptools])' --run 'pypy -c "import setuptools"'
/nix/store/wciajzl7c5r76j32l8aj265bw7pdrqwf-pypy_prebuilt-6.0.0/bin/pypy: /nix/store/kimqdijh6r0p8d6if8xacnijl2y4ngw5-openssl-1.0.2q/lib/libssl.so.1.0.0: no version information available (required by /nix/store/wciajzl7c5r76j32l8aj265bw7pdrqwf-pypy_prebuilt-6.0.0/lib/libpypy-c.so)
/nix/store/wciajzl7c5r76j32l8aj265bw7pdrqwf-pypy_prebuilt-6.0.0/bin/pypy: /nix/store/kimqdijh6r0p8d6if8xacnijl2y4ngw5-openssl-1.0.2q/lib/libssl.so.1.0.0: no version information available (required by /nix/store/wciajzl7c5r76j32l8aj265bw7pdrqwf-pypy_prebuilt-6.0.0/lib/libpypy-c.so)
/nix/store/wciajzl7c5r76j32l8aj265bw7pdrqwf-pypy_prebuilt-6.0.0/bin/pypy: /nix/store/kimqdijh6r0p8d6if8xacnijl2y4ngw5-openssl-1.0.2q/lib/libcrypto.so.1.0.0: no version information available (required by /nix/store/wciajzl7c5r76j32l8aj265bw7pdrqwf-pypy_prebuilt-6.0.0/lib/libpypy-c.so)
Traceback (most recent call last):
  File "<module>", line 1, in <module>
ImportError: No module named setuptools
```
