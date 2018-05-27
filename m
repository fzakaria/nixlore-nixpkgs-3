From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setuptools-scm was unable to detect version
Date: Sun, 27 May 2018 12:56:50 +0000
Message-ID: <41136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41136
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to bump a python package. I switched the source from pypi to github in order to get the latest patch but then creating the python environment python.withPackages(ps: [ ps.myPackage]), it triggers
```
these derivations will be built:
  /nix/store/n9rybrvj8yrgsjjzqjkk1sn3wh1a3igw-python2.7-PyBindGen-0.18.0.drv
  /nix/store/gn1mfm69a2s6yv8rnwb74wp4cd46lmz1-python-2.7.14-env.drv
building '/nix/store/n9rybrvj8yrgsjjzqjkk1sn3wh1a3igw-python2.7-PyBindGen-0.18.0.drv'...
unpacking sources
unpacking source archive /nix/store/hp6zhvyla76c5lsrqwc2my7d3g7sl8mb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/wutils.py
patching sources
configuring
building
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 27, in <module>
    'Programming Language :: Python :: 3',
  File "/nix/store/hf7ls1fdzs5qpr1kl083agyhhv15wfa7-python2.7-bootstrapped-pip-9.0.3/lib/python2.7/site-packages/setuptools/__init__.py", line 129, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/lib/python2.7/distutils/core.py", line 111, in setup
    _setup_distribution = dist = klass(attrs)
  File "/nix/store/hf7ls1fdzs5qpr1kl083agyhhv15wfa7-python2.7-bootstrapped-pip-9.0.3/lib/python2.7/site-packages/setuptools/dist.py", line 372, in __init__
    _Distribution.__init__(self, attrs)
  File "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/lib/python2.7/distutils/dist.py", line 287, in __init__
    self.finalize_options()
  File "/nix/store/hf7ls1fdzs5qpr1kl083agyhhv15wfa7-python2.7-bootstrapped-pip-9.0.3/lib/python2.7/site-packages/setuptools/dist.py", line 528, in finalize_options
    ep.load()(self, ep.name, value)
  File "/nix/store/npprm7wpsh1913zvn7xplhxf9vi2slds-python2.7-setuptools_scm-1.17.0/lib/python2.7/site-packages/setuptools_scm/integration.py", line 22, in version_keyword
    dist.metadata.version = get_version(**value)
  File "/nix/store/npprm7wpsh1913zvn7xplhxf9vi2slds-python2.7-setuptools_scm-1.17.0/lib/python2.7/site-packages/setuptools_scm/__init__.py", line 119, in get_version
    parsed_version = _do_parse(root, parse)
  File "/nix/store/npprm7wpsh1913zvn7xplhxf9vi2slds-python2.7-setuptools_scm-1.17.0/lib/python2.7/site-packages/setuptools_scm/__init__.py", line 97, in _do_parse
    "use git+https://github.com/user/proj.git#egg=proj" % root)
LookupError: setuptools-scm was unable to detect version for '/build/source'.

Make sure you're either building from a fully intact git repository or PyPI tarballs. Most other sources (such as GitHub's tarballs, a git checkout without the .git folder) don't contain the necessary metadata and will not work.

For example, if you're using pip, instead of https://github.com/user/proj/archive/master.zip use git+https://github.com/user/proj.git#egg=proj
note: keeping build directory '/tmp/nix-build-python2.7-PyBindGen-0.18.0.drv-3'

```
I tried replacing the url with the one given  to no avail (with fetchgit and builtins.fetchGit)
When googling for the error, it seemed like a bug in setuptools_scm . The version 2.1.0 is out https://github.com/pypa/setuptools_scm while nixpkgs contains 1.17.0. Any reason not to bump it ?

### Steps to reproduce
create a python environment with pybindgen and override its src with
```
  src = fetchFromGitHub {
    owner = "gjcarneiro";
    repo = "pybindgen";
    rev = "ef30ba23dd23afe41aef5bc9aced71c112ccc22e";
    sha256 = "1x6paa2r7brmfi4wpx9vvjs64n71k4viy8rq91x9ri0fss1666vj";
  };

```
## Technical details

nixos-unstable 5da85431fb1df4fb3ac36730b2591ccc9bdf5c21

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41136
