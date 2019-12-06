From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.z3` cannot be used as a dependency
Date: Fri, 06 Dec 2019 23:58:30 +0000
Message-ID: <75125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75125
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am packaging an application requiring z3 as a dependency: [claripy](https://github.com/angr/claripy/blob/master/setup.py#L19) (note that `z3-solver` is just a name for PyPi, the python code is the one from `Z3`).

Unfortunately, my build hits the error:
```
ERROR: Could not find a version that satisfies the requirement z3>=4.8.5.0 (from claripy==8.19.10.30) (from versions: none)
ERROR: No matching distribution found for z3>=4.8.5.0 (from claripy==8.19.10.30)
```


**To Reproduce**

Try to build the following package:
```
{ buildPythonPackage
, cachetools
, fetchFromGitHub
, future
, pkgs
, z3
}:

buildPythonPackage rec {
  pname = "claripy";
  version = "8.19.10.30";

  propagatedBuildInputs = [ cachetools future z3 ];

  src = fetchFromGitHub {
    owner = "angr";
    repo = "claripy";
    rev = "adf7452ff7226544cf2f19dc6d510728ba430758";
    sha256 = "1279d3smdrmhnyk5hqgm7p21mc4q34viqpnjkhg9mcqnjg3h3i6g";
  };

  # skip tests
  doCheck = false;

  patchPhase = ''
    sed -i "s/z3-solver/z3/" setup.py
  '';
}
```

*Note* that after solving this issues, the expression should fail to build because the dependency on `pysmt` is not met. For the sake of simplicity of this example, I did not include my expression for `pysmt`.


**Additional context**

b21994d4 made `Z3` importable from python.
However, it seems that `pip` fails to find it.

```
$ nix-shell -p 'python3.withPackages(ps: with ps; [ z3 ])' --run 'python -c "import z3; print(z3.Z3_get_full_version())"'
Z3 4.8.5.0

$ nix-shell -p 'python3.withPackages(ps: with ps; [ pip z3 ])' --run 'pip list'
these derivations will be built:
  /nix/store/3qc0wikvwsks10kpb4gls8v65a6pdwmj-python3-3.7.5-env.drv
building '/nix/store/3qc0wikvwsks10kpb4gls8v65a6pdwmj-python3-3.7.5-env.drv'...
created 254 symlinks in user environment
Package    Version            
---------- -------------------
pip        19.3.1             
setuptools 41.6.0.post20191128
```


**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(pamplemousse): `"nixos-hardware"`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497, nixos-hardware"`
 - nixpkgs: `/home/pamplemousse/Workspace/tools/nixpkgs`
```


Poke @FRidh.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75125
