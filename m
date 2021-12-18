From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Sat, 18 Dec 2021 12:29:46 +0000
Message-ID: <39356.c997195765@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-997195765
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is any work on this being done? I'm currently working around this problem by manually setting PYTHONPATH,
e.g.:
```bash
PYTHONPATH=/nix/store/z5c5hfmhglwm8gchs1qy00ghafrp3r7w-pypy2.7-purepng-0.2.0/site-packages/: pypy script.py
```

This is far from ideal, as it's rather difficult to find the site-packages paths for *this* instance of `pypy.withPackages` that was built.
