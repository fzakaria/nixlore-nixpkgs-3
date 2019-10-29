From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.4.1 -> 2.5.0
Date: Tue, 29 Oct 2019 06:14:34 +0000
Message-ID: <72059.rc339906934@nixpkgs.nixlore.dev>
In-Reply-To: <72059.patch.4d39da3f4bad@nixpkgs.nixlore.dev>
References: <72059@nixpkgs.nixlore.dev> <72059.patch.4d39da3f4bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72059#discussion_r339906934
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/pkg.nix b/pkgs/development/python-modules/buildbot/pkg.nix
> @@ -6,7 +6,7 @@ buildPythonPackage rec {

```suggestion
  disabled = isPy27;

```
python2 no longer supported:
```
builder for '/nix/store/7x9nxc3f389kvymq39cxqsll1cydmm57-python2.7-buildbot-console-view-2.5.0.drv' failed with exit code 1; last 10 log lines:
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 24
      file=sys.stderr)
          ^
  SyntaxError: invalid syntax
builder for '/nix/store/ldpks4ascfznrrz1fb2qm77f1yriww9s-python2.7-buildbot-grid-view-2.5.0.drv' failed with exit code 1; last 10 log lines:
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 24
      file=sys.stderr)
          ^
  SyntaxError: invalid syntax
builder for '/nix/store/jakr8nz715y7ckqbjzzqpkdmgld7yy2m-python2.7-buildbot-wsgi-dashboards-2.5.0.drv' failed with exit code 1; last 10 log lines:
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 24
      file=sys.stderr)
          ^
  SyntaxError: invalid syntax
builder for '/nix/store/vyldijnxlp3r0x5lklsrvavygq814q6i-python2.7-buildbot-waterfall-view-2.5.0.drv' failed with exit code 1; last 10 log lines:
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 24
      file=sys.stderr)
          ^
  SyntaxError: invalid syntax
builder for '/nix/store/wsknkgp86ph08flxrc8sq3l5yv7iwjp8-python2.7-buildbot-www-2.5.0.drv' failed with exit code 1; last 10 log lines:
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 25
      'available on pypi', file=sys.stderr)
                               ^
  SyntaxError: invalid syntax
cannot build derivation '/nix/store/zd9qb53i2m1lwqynrisgbyds17a4lmcs-env.drv': 5 dependencies couldn't be built
[14 built (5 failed), 2 copied (0.0 MiB), 0.0 MiB DL]
error: build of '/nix/store/zd9qb53i2m1lwqynrisgbyds17a4lmcs-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72059
5 package failed to build:
python27Packages.buildbot-plugins.console-view python27Packages.buildbot-plugins.grid-view python27Packages.buildbot-plugins.waterfall-view python27Packages.buildbot-plugins.wsgi-dashboards python27Packages.buildbot-plugins.www

13 package were build:
buildbot buildbot-full buildbot-ui python37Packages.buildbot-plugins.console-view python37Packages.buildbot-plugins.grid-view python37Packages.buildbot-plugins.waterfall-view python37Packages.buildbot-plugins.wsgi-dashboards python37Packages.buildbot-plugins.www python38Packages.buildbot-plugins.console-view python38Packages.buildbot-plugins.grid-view python38Packages.buildbot-plugins.waterfall-view python38Packages.buildbot-plugins.wsgi-dashboards python38Packages.buildbot-plugins.www
```
