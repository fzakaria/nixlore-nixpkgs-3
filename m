From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Sun, 18 Aug 2019 11:23:21 +0000
Message-ID: <39356.c522313084@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-522313084
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prebuilt ones function with Nixpkgs at f2c619fae8e2b82cde03c91bad45cf7f30b4841a:
```
$ nix run  "(import ./. {}).pythonInterpreters.pypy36_prebuilt.withPackages(ps: with ps; [ pytest ])" --command "pytest"
```
