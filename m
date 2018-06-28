From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cheroot: fixed tests
Date: Thu, 28 Jun 2018 08:13:17 +0000
Message-ID: <42716.c400951270@nixpkgs.nixlore.dev>
In-Reply-To: <42716@nixpkgs.nixlore.dev>
References: <42716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42716#issuecomment-400951270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42716&attempt_id=65de41a1-7de0-44fe-a2ad-128dea976f87)

Attempted: python2.pkgs.cheroot, python3.pkgs.cheroot

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1065, in obtain
    return installer(requirement)
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 581, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools_scm_git_archive>=1.0')
builder for '/nix/store/zm6lqqd8ifvz018f9n7ihl3lzm15m7hp-python3.6-cheroot-6.3.2.drv' failed with exit code 1
error: build of '/nix/store/aly7gx2nr0pb1wk7c69vgvp4s4hax338-python2.7-cheroot-6.3.2.drv', '/nix/store/zm6lqqd8ifvz018f9n7ihl3lzm15m7hp-python3.6-cheroot-6.3.2.drv' failed
```
