From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: `No module named pkg_resources` in develop mode
Date: Wed, 23 May 2018 07:21:14 +0000
Message-ID: <40971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40971
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As I am trying to quickly iterate/debug a package (the systemwide python package install works fine but I want to run it in develop mode to debug its interactions with other components) I want to add to nixpkgs, I've written this shell.nix :
```
with import <nixpkgs> {};

pythonPackages.buildPythonApplication {
  name = "mininet";
  version="alpha";

  propagatedBuiltInputs = [ 
    pythonPackages.setuptools 
  ];
  src = ./.;

}

```
Then I run `$ nix-shell` and starts the python application called `mn`. If I start it with just `mn`, it starts ok but doesn't have the right to communicate with the other components. If I start it with sudo it fails with
```
sudo mn -v debug --switch ovsk
Traceback (most recent call last):
  File "/run/user/1000/tmp.pz8zG9r521/bin/mn", line 4, in <module>
    __import__('pkg_resources').require('mininet===2.3.0d1')
ImportError: No module named pkg_resources
```
I've seen that some packages tend to write
```
    postInstall = ''
      echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
      echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/mgmt/__init__.py
    '';
```
not sure that would work in nix-shell ?

@FRidh any idea as how to fix it or work around ? I need to make frequent changes to the python code so I insist on the develop mode `src=./.;`.

## Technical details
nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40971
