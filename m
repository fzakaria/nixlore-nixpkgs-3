From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Thu, 25 Jun 2020 16:55:19 +0000
Message-ID: <83614.c649699496@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-649699496
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh any ideas why I get `ModuleNotFoundError: No module named 'maturin'` ?

Should I try to add it to `PATH`?

EDIT: feel free to ping me on #nixos if you want me to test anything.

**default.nix**
```nix
let
  nixpkgs = import <nixpkgs> {};
in
nixpkgs.python3Packages.buildPythonPackage rec {
  name = "something-${version}";
  version = "0.0.1";
  format = "pyproject";

  nativeBuildInputs = [ nixpkgs.maturin ];

  src = ./.;
}
```
**pyproject.toml**
```toml
[build-system]
requires = ["maturin"]
build-backend = "maturin"
```
**log**
```
❯ nix-build .
these derivations will be built:
  /nix/store/4q9c2gja115rjyricl05x47v8c8gg6d8-python3.8-something-0.0.1.drv
building '/nix/store/4q9c2gja115rjyricl05x47v8c8gg6d8-python3.8-something-0.0.1.drv'...
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/9b60bppkmhghwvfjwag5z2lm5xvxhvff-maturin
source root is maturin
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file maturin/pyproject.toml
patching sources
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
Processing /build/maturin
    Preparing wheel metadata ... done
ERROR: Exception:
Traceback (most recent call last):
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/cli/base_command.py", line 188, in _main
    status = self.run(options, args)
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/cli/req_command.py", line 185, in wrapper
    return func(self, options, args)
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/commands/wheel.py", line 159, in run
    requirement_set = resolver.resolve(
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/resolution/legacy/resolver.py", line 179, in resolve
    discovered_reqs.extend(self._resolve_one(requirement_set, req))
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/resolution/legacy/resolver.py", line 362, in _resolve_one
    abstract_dist = self._get_abstract_dist_for(req_to_install)
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/resolution/legacy/resolver.py", line 314, in _get_abstract_dist_for
    abstract_dist = self.preparer.prepare_linked_requirement(req)
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/operations/prepare.py", line 487, in prepare_linked_requirement
    abstract_dist = _get_prepared_distribution(
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/operations/prepare.py", line 91, in _get_prepared_distribution
    abstract_dist.prepare_distribution_metadata(finder, build_isolation)
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/distributions/sdist.py", line 40, in prepare_distribution_metadata
    self.req.prepare_metadata()
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/req/req_install.py", line 550, in prepare_metadata
    self.metadata_directory = self._generate_metadata()
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/req/req_install.py", line 535, in _generate_metadata
    return generate_metadata(
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/operations/build/metadata.py", line 36, in generate_metadata
    distinfo_dir = backend.prepare_metadata_for_build_wheel(
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_vendor/pep517/wrappers.py", line 176, in prepare_metadata_for_build_wheel
    return self._call_hook('prepare_metadata_for_build_wheel', {
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_vendor/pep517/wrappers.py", line 265, in _call_hook
    raise BackendUnavailable(data.get('traceback', ''))
pip._vendor.pep517.wrappers.BackendUnavailable: Traceback (most recent call last):
  File "/nix/store/8cxkx34jv9jbwxzb5aix53f1bjrpy6aj-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_vendor/pep517/_in_process.py", line 86, in _build_backend
    obj = import_module(mod_path)
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 973, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'maturin'


builder for '/nix/store/4q9c2gja115rjyricl05x47v8c8gg6d8-python3.8-something-0.0.1.drv' failed with exit code 2
error: build of '/nix/store/4q9c2gja115rjyricl05x47v8c8gg6d8-python3.8-something-0.0.1.drv' failed
```
