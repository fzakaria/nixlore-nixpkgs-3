From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.python35Packages.jupyter collides with itself (or its dependencies)
Date: Fri, 03 Mar 2017 22:39:16 +0000
Message-ID: <23466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23466
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to set up a single Python environment with [Jupyter](https://jupyter.org/) through `~/.nixpkgs/config.nix` fails unless `ignoreCollisions = true;` is added because `nixos.python35Packages.jupyter` collides with itself.

### Steps to reproduce

`~/.nixpkgs/config.nix`:
```nix
{
  packageOverrides = pkgs: with pkgs; {
    myPythonEnv = python35.buildEnv.override {
      extraLibs = with python35Packages; [jupyter];
    };
  };
}
```
Try to install `myPythonEnv`:
```
sh-4.3$ nix-env -iA nixos.myPythonEnv
installing ‘python3-3.5.2-env’
these derivations will be built:
  /nix/store/anwfhwmgniv4wafvjxn7frv16p4n3ppq-python3-3.5.2-env.drv
building path(s) ‘/nix/store/fzkn2zb1fr6bihzd4aw8sl1p88d4kpfr-python3-3.5.2-env’
collision between `/nix/store/4xdbh4cbwmyfdlrby01vpnzgssjmib7m-python3.5-jupyter-1.0.0/lib/python3.5/site-packages/jupyter.py' and `/nix/store/lxipvgq8p9kk99jzd95iijs2q2vrqsf4-python3.5-jupyter_core-4.1.1/lib/python3.5/site-packages/jupyter.py'
builder for ‘/nix/store/anwfhwmgniv4wafvjxn7frv16p4n3ppq-python3-3.5.2-env.drv’ failed with exit code 25
error: build of ‘/nix/store/anwfhwmgniv4wafvjxn7frv16p4n3ppq-python3-3.5.2-env.drv’ failed
```

Tested with a fresh user account, confirmed on a second machine.

Adding `ignoreCollisions = true;` allows installation to succeed.

## Technical details

* NixOS: `16.09.1803.40de598 (Flounder)`
* Nix version: `1.11.6`
* Nixpkgs version: `16.09.1803.40de598`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23466
