From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stevedore: add pbr to propagatedBuildInputs
Date: Sun, 06 Sep 2015 21:11:11 +0000
Message-ID: <9630.c138125444@nixpkgs.nixlore.dev>
In-Reply-To: <9630@nixpkgs.nixlore.dev>
References: <9630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9630#issuecomment-138125444
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbakke It was a runtime crash:
```
~  nix-shell -p pythonPackages.flexget --run flexget                                                 ~
Traceback (most recent call last):
  File "/nix/store/3j6zxfpxagn0d841192dq6f7m5llzjw0-python2.7-FlexGet-1.2.337/bin/.flexget-wrapped", line 6, in <module>
    from pkg_resources import load_entry_point
  File "/nix/store/1axqs4cf1rrf7kdvfm705vlis98n8xc7-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 3084, in <module>
    @_call_aside
  File "/nix/store/1axqs4cf1rrf7kdvfm705vlis98n8xc7-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 3070, in _call_aside
    f(*args, **kwargs)
  File "/nix/store/1axqs4cf1rrf7kdvfm705vlis98n8xc7-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 3097, in _initialize_master_working_set
    working_set = WorkingSet._build_master()
  File "/nix/store/1axqs4cf1rrf7kdvfm705vlis98n8xc7-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 651, in _build_master
    ws.require(__requires__)
  File "/nix/store/1axqs4cf1rrf7kdvfm705vlis98n8xc7-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 952, in require
    needed = self.resolve(parse_requirements(requirements))
  File "/nix/store/1axqs4cf1rrf7kdvfm705vlis98n8xc7-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 839, in resolve
    raise DistributionNotFound(req, requirers)
pkg_resources.DistributionNotFound: The 'pbr<2.0,>=1.3' distribution was not found and is required by stevedore
```
