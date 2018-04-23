From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Mon, 23 Apr 2018 07:30:25 +0000
Message-ID: <39356.c383480967@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-383480967
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you mean `pkgs/development/interpreters/python/setup-hook.sh`, I don’t think that’s involved, as none of `DETERMINISTIC_BUILD`, `PYTHONHASHSEED`, nor `PYTHONNOUSERSITE` are set in either the non-working `nix-shell --pure -p 'pypy.withPackages (ps: [ps.setuptools])'` or the working `nix-shell --pure -p 'python.withPackages (ps: [ps.setuptools])'`.
