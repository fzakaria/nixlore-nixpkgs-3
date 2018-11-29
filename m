From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 14:41:36 +0000
Message-ID: <51230.c442857568@nixpkgs.nixlore.dev>
In-Reply-To: <51230@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#issuecomment-442857568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51230&attempt_id=d8b72ecc-9c81-4b1d-852c-875de65c3174)

Attempted: python3Packages.livereload, python2Packages.livereload, python2Packages.ruamel_yaml, python3Packages.ruamel_yaml, python2Packages.chalice, python3Packages.chalice, python2Packages.PyLTI, python2Packages.jmespath, python3Packages.jmespath, python2Packages.nose-randomly, python3Packages.nose-randomly, python2Packages.httpretty, python3Packages.httpretty, python3Packages.factory_boy, python3Packages.Quandl

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.PyLTI, python2Pacakges.factory_boy, python2Pacakges.Quandl

Partial log (click to expand)
```

=============================== warnings summary ===============================
pylti/tests/test_flask.py::TestFlask::test_access_to_oauth_resource
  /nix/store/sdw4p9lls1zx1dhv4lzr2kdcmb0k0afv-python2.7-Flask-1.0.2/lib/python2.7/site-packages/flask/sessions.py:208: UserWarning: "localhost" is not a valid cookie domain, it must contain a ".". Add an entry to your hosts file, for example "localhost.localdomain", and use that instead.
    ' "{rv}.localdomain", and use that instead.'.format(rv=rv)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 85 passed, 1 warnings in 2.00 seconds =====================
pytestcachePhase
error: build of '/nix/store/9sv1f5v48h43hh35ak2gqmjqb5ia5bq0-python3.7-chalice-1.6.1.drv' failed
```
