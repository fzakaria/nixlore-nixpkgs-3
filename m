From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapnik: Fix build
Date: Sun, 09 Sep 2018 20:46:45 +0000
Message-ID: <46441.c419743870@nixpkgs.nixlore.dev>
In-Reply-To: <46441@nixpkgs.nixlore.dev>
References: <46441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46441#issuecomment-419743870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46441&attempt_id=dea94b8b-2f2f-40f2-b058-78fee9c1c6bd)

Attempted: python27Packages.python-mapnik, python36Packages.python-mapnik

Partial log (click to expand)
```
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 121, in <module>
    ] + ['-l%s' % i for i in get_boost_library_names()])
  File "setup.py", line 67, in get_boost_library_names
    raise EnvironmentError(msg)
OSError:
Missing boost_python boost library, try to add its name with BOOST_PYTHON_LIB environment var.
builder for '/nix/store/d0f5s9z6gyfga4xy2rxqz1pdxvgi9wz3-python3.6-python-mapnik-3.0.13.drv' failed with exit code 1
error: build of '/nix/store/d0f5s9z6gyfga4xy2rxqz1pdxvgi9wz3-python3.6-python-mapnik-3.0.13.drv', '/nix/store/gsf8cl6flia0qp0x5482s6qvhri7xhmb-python2.7-python-mapnik-3.0.13.drv' failed
```
