From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Wed, 16 Jan 2019 17:08:08 +0000
Message-ID: <39356.c454859662@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-454859662
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `pypy` doesn't support `PYTHONHOME`. It's not documented, and setting it has no effect on `sys.prefix` or `sys.exec_prefix`. Also, the `site-packages` folder that is used when building packages is hardcoded at build-time it seems, which is pretty annoying. I think it would be good if pypy's sysconfig was more like that of cpython. However, during runtime, the `site-packages` folder on `sys.path` is elsewhere.
