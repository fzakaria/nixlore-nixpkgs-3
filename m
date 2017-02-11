From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Sat, 11 Feb 2017 08:51:03 +0000
Message-ID: <21636.c279130759@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#issuecomment-279130759
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are more packages to add so the tests pass, but I'll plan to do that in another PR.

If you maintain this package, then that's fine. But please do so before we branch off for 17.03.
I got the following error when I ran `$ nox-review pr 21636`
```
No local packages or working download links found for setuptools_scm
Traceback (most recent call last):
  File "nix_run_setup.py", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 89, in <module>
    'zookeeper = apscheduler.jobstores.zookeeper:ZookeeperJobStore [zookeeper]'
  File "/nix/store/wmbq6d0lk01s28jy2sgy7ir2qlkb1zkp-python-2.7.13/lib/python2.7/distutils/core.py", line 111, in setup
    _setup_distribution = dist = klass(attrs)
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 315, in __init__
    self.fetch_build_eggs(attrs['setup_requires'])
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 361, in fetch_build_eggs
    replace_conflicting=True,
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 846, in resolve
    dist = best[req.key] = env.best_match(req, ws, installer)
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1118, in best_match
    return self.obtain(req, installer)
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1130, in obtain
    return installer(requirement)
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 429, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/191knf3y8c92ahlcj9ziry1idfckzaz0-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/easy_install.py", line 659, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools_scm')
builder for ‘/nix/store/1nqzkihd5jnqpjf3310arnxb7c8lh73b-python2.7-APScheduler-3.3.1.drv’ failed with exit code 1
killing process 21303
error: build of ‘/nix/store/1nqzkihd5jnqpjf3310arnxb7c8lh73b-python2.7-APScheduler-3.3.1.drv’ failed
```
@domenkozar you're listed also as maintainer. Will you still?
