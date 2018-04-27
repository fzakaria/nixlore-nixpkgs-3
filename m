From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tensorboard results in error about html5lib when used with python 3.6m
Date: Fri, 27 Apr 2018 03:29:28 +0000
Message-ID: <39588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39588
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing `tensorflow-tensorboard` gives this error:

```
error: html5lib-0.9999999 not supported for interpreter python3.6m
```

### Steps to reproduce

Using this shell.nix:

```
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/6c064e6b1f34a8416f990db0cc617a7195f71588.tar.gz) {}
}:
  with pkgs;
  let
    python = python36;
  in
    python.pkgs.buildPythonApplication {
      name = "testenv";
      buildInputs =  (with python.pkgs; [
        tensorflowWithCuda
        tensorflow-tensorboard
      ]);
    }
```

The hash is the current latest hash on `nixpkgs-unstable`.

@abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39588
