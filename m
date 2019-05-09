From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.03] tensorflow-tensorboard requires tensorflow python module to be importable
Date: Thu, 09 May 2019 03:06:47 +0000
Message-ID: <61173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61173
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the latest 19.03, the new `tensorflow-tensorboard` Nix package exports an executable called `tensorboard`. To run this executable it needs to be able to import `tensorflow`. Otherwise it comes up with an error:
```
Traceback (most recent call last):
  File "/nix/store/4hpsjw1a9yvw2skx5kjjc0kp3lqy57ad-python3.6-tensorflow-tensorboard-1.13.0/bin/.tensorboard-wrapped", line 7, in <module>
    from tensorboard.main import run_main
  File "/nix/store/4hpsjw1a9yvw2skx5kjjc0kp3lqy57ad-python3.6-tensorflow-tensorboard-1.13.0/lib/python3.6/site-packages/tensorboard/main.py", line 42, in <module>
    import tensorflow as tf  # pylint: disable=unused-import
ModuleNotFoundError: No module named 'tensorflow'
```
Now usually I solved this inside `nix-shell` where I just add `tensorflowWithoutCuda` as a `propagatedBuildInput`, and then `tensorboard` works inside the nix-shell.

However if I'm trying build a custom package that calls `tensorboard` via `subprocess.run` in Python, even if my own package has `tensorboardWithoutCuda` in the `propagatedBuildInputs`, the `tensorflow` Python module is not added to the PYTHONPATH for the `tensorboard` executable. So when your own custom executable calls `tensorboard`, it results in `tensorboard` reporting that it cannot find `tensorflow` module.

### Steps to reproduce
```nix
{
  pkgs ? import ./pkgs.nix,
  pythonPath ? "python36"
}:
  with pkgs;
  let
    python = lib.getAttrFromPath (lib.splitString "." pythonPath) pkgs;
  in
    python.pkgs.buildPythonApplication rec {
      pname = "tensorboard-dashboard";
      version = "0.0.1";
      src = lib.cleanSourceWith {
        filter = (path: type:
          ! (builtins.any
              (r: (builtins.match r (builtins.baseNameOf path)) != null)
              [
                "pip_packages"
                ".*\.egg-info"
                "\.env"
                "tmp"
                "logs"
              ])
        );
        src = lib.cleanSource ./.;
      };
      nativeBuildInputs = [
        makeWrapper
        python.pkgs.pip
      ];
      propagatedNativeBuildInputs = (with python.pkgs;[
        tensorflow-tensorboard
      ]);
      propagatedBuildInputs = (with python.pkgs; [
        setuptools
        tensorflowWithoutCuda # tensorboard requires tensorflow
      ]);
      # remove this when setuptools becomes compatible with tensorflow's setuptools requirement
      installFlags = [ "--no-deps" ];
    }
```
If you have a `setup.py` that registers this executable:
```py
#!/usr/bin/env python3

import subprocess

def main():
    print('Running')
    subprocess.run(['tensorboard', '--help'])
    print('Ran')

if __name__ == '__main__':
    main()
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61173
