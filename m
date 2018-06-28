From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cheroot: fixed tests
Date: Thu, 28 Jun 2018 08:13:13 +0000
Message-ID: <42716.c400951248@nixpkgs.nixlore.dev>
In-Reply-To: <42716@nixpkgs.nixlore.dev>
References: <42716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42716#issuecomment-400951248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42716&attempt_id=8aaddb47-a86e-4232-a68a-c4245d9496c2)

Attempted: python2.pkgs.cheroot, python3.pkgs.cheroot

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/ad7n4dkms5msmay061q5sj2n2dwdjfrs-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1065, in obtain
    return installer(requirement)
  File "/nix/store/ad7n4dkms5msmay061q5sj2n2dwdjfrs-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 581, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/ad7n4dkms5msmay061q5sj2n2dwdjfrs-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools_scm_git_archive>=1.0')
builder for '/nix/store/7yv498ivw3n7c676fhivqagpzdm7icnm-python3.6-cheroot-6.3.2.drv' failed with exit code 1
error: build of '/nix/store/29dd1jj24nvwbyxijb933q3k4mdqx9si-python2.7-cheroot-6.3.2.drv', '/nix/store/7yv498ivw3n7c676fhivqagpzdm7icnm-python3.6-cheroot-6.3.2.drv' failed
```
