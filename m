From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapnik: Fix build
Date: Sun, 09 Sep 2018 20:38:11 +0000
Message-ID: <46441.c419743345@nixpkgs.nixlore.dev>
In-Reply-To: <46441@nixpkgs.nixlore.dev>
References: <46441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46441#issuecomment-419743345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46441&attempt_id=d515f925-e45c-44d1-84fc-e40c45e9ced4)

Attempted: python27Packages.python-mapnik, python36Packages.python-mapnik

Partial log (click to expand)
```
  File "setup.py", line 121, in <module>
    ] + ['-l%s' % i for i in get_boost_library_names()])
  File "setup.py", line 67, in get_boost_library_names
    raise EnvironmentError(msg)
OSError:
Missing boost_python boost library, try to add its name with BOOST_PYTHON_LIB environment var.
Missing boost_thread boost library, try to add its name with BOOST_THREAD_LIB environment var.
Missing boost_system boost library, try to add its name with BOOST_SYSTEM_LIB environment var.
builder for '/nix/store/xlryi5fcy3zigcirky7rk16qf6xgycmk-python3.6-python-mapnik-3.0.13.drv' failed with exit code 1
error: build of '/nix/store/q92n8kakmlh9hfnbdvyfp4ih7mahh21b-python2.7-python-mapnik-3.0.13.drv', '/nix/store/xlryi5fcy3zigcirky7rk16qf6xgycmk-python3.6-python-mapnik-3.0.13.drv' failed
```
