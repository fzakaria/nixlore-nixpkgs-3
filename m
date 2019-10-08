From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaged versions of Python modules hypothesis and typing are incompatible
Date: Tue, 08 Oct 2019 12:25:05 +0000
Message-ID: <70431.c539487827@nixpkgs.nixlore.dev>
In-Reply-To: <70431@nixpkgs.nixlore.dev>
References: <70431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70431#issuecomment-539487827
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it affects 19.09 as well:
```
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/release-19.09.tar.gz -p 'python.withPackages (ps: [ ps.hypothesis ps.typing ps.enum34 ])' --run 'python -c "import hypothesis"'
unpacking 'https://github.com/NixOS/nixpkgs/archive/release-19.09.tar.gz'...
these derivations will be built:
  /nix/store/l1p2zwmfy77pq59hiiq7p39wa67ih2mz-python-2.7.16-env.drv
building '/nix/store/l1p2zwmfy77pq59hiiq7p39wa67ih2mz-python-2.7.16-env.drv'...
created 687 symlinks in user environment
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/8m9k8hqwm9xn756bvn56zvijw58jccij-python-2.7.16-env/lib/python2.7/site-packages/hypothesis/__init__.py", line 26, in <module>
    from hypothesis._settings import settings, Verbosity, Phase, HealthCheck, unlimited
  File "/nix/store/8m9k8hqwm9xn756bvn56zvijw58jccij-python-2.7.16-env/lib/python2.7/site-packages/hypothesis/_settings.py", line 40, in <module>
    from hypothesis.internal.compat import string_types
  File "/nix/store/8m9k8hqwm9xn756bvn56zvijw58jccij-python-2.7.16-env/lib/python2.7/site-packages/hypothesis/internal/compat.py", line 302, in <module>
    typing_root_type = (typing._Final, typing._GenericAlias)  # type: ignore
AttributeError: 'module' object has no attribute '_GenericAlias'
```
