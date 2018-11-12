From: "etiennebatise" <etiennebatise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: async_generator: not available for python35
Date: Mon, 12 Nov 2018 14:15:01 +0000
Message-ID: <50271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50271
X-GitHub-Login: etiennebatise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The derivation `python35Packages.async_generator` is available but cannot be built. I get the following error :
```
No matching distribution found for async-generator>=1.3; python_version == "3.5" (from pytest-asyncio==0.9.0)

``` 

I get the original package to work in a nix-shell with the following derivation:

```
with python35Packages;

...

  async_generator = buildPythonPackage rec {
    pname = "async_generator";
    version = "1.10";
    name = "${pname}-${version}";
    src =  fetchPypi {
        inherit pname version;
        sha256 = "6ebb3d106c12920aaae42ccb6f787ef5eefdcdd166ea3d628fa8476abe712144";
    };
    doCheck = false;
    prePatch = "touch README.rst";
  };

...

```

### Steps to reproduce
```
nix run nixpkgs.python35Packages.async_generator
```


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 18.09beta302.9fa6a261fb2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(etienne): `""`
 - channels(root): `"nixos-18.09.1228.a4c4cbb613c, nixpkgs-19.03pre158005.32340793aaf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50271
