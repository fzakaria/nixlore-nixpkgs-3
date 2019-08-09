From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python virtualenv not working because of sys.prefix mismatch
Date: Fri, 09 Aug 2019 07:22:17 +0000
Message-ID: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**  

Virtualenvwrapper in current nixpkgs-unstable exits with the following error when creating a new virtual environment.

```
ERROR: The executable /tmp/venv/bin/python3.7 is not functioning
ERROR: It thinks sys.prefix is '/nix/store/zjzq4qp81z8qnnnchnkycmsq0impw173-python3-3.7.4' (should be '/tmp/venv')
ERROR: virtualenv is not compatible with this system or executable
```

This might be intended behavior, [maybe because of this PR](https://github.com/NixOS/nixpkgs/issues/22688), but then [this section of the wiki probably needs a bit of attention](https://nixos.wiki/wiki/Python#pip).

**To Reproduce**

1. write `default.nix`
```nix
with import (builtins.fetchGit {
  # Descriptive name to make the store path easier to identify
  name = "nixpkgs-fixed-rev";
  url = https://github.com/NixOS/nixpkgs-channels/;

  # current unstable:
  rev = "002b853782e939c50da3fa7d424b08346f39eb6f";

  # 19.03 release:
  #ref = "nixos-19.03"; # 56d94c8c69f8cac518027d191e2f8de678b56088
}) {};

let
  python-with-base-packages = python3.withPackages(ps: with ps; [
    ipython
    virtualenvwrapper
    # the following packages are related to the dependencies of your python
    # project.
    # In this particular example the python modules listed in the
    # requirements.txt require the following packages to be installed locally
    # in order to compile any binary extensions they may require.
    #
  ]);

in stdenv.mkDerivation {
  name = "virtualenvwarpper-test";

  src = null;

  buildInputs = [
    python-with-base-packages
  ];

  shellHook = ''
    # set SOURCE_DATE_EPOCH so that we can use python wheels
    SOURCE_DATE_EPOCH=$(date +%s)

    set -x

    if [ ! -e venv/bin/activate ]; then
      virtualenv --system-site-packages --clear venv
    fi
    source venv/bin/activate
    export PATH="''${PATH}:venv/bin"

    if [ -e requirements.txt ]; then
      pip install -r requirements.txt
    fi

    set +x

  '';
}

```
2. `nix-shell`

**Expected behavior**
The behavior virtualenv shows when switching in the `default.nix` posted above to the 19.03 release.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.136, NixOS, 19.09pre188002.e275a6c2f38 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188002.e275a6c2f38, nixos-hardware, nixpkgs-19.09pre187222.002b853782e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66366
