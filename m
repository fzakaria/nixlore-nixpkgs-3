From: "aswan89" <aswan89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PYTHONPATH is not available in environment when using python.buildEnv or python.withPackages
Date: Wed, 08 May 2019 14:43:43 +0000
Message-ID: <61144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61144
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When troubleshooting an issue (rstudio/reticulate#487 ) with the R package reticulate (designed to allow the use of python packages within R) it was discovered that the issue was related to reticulate relying on PYTHONPATH for finding the python packages of interest.

This was eventually solved with a call to mkShell and shellHooks to manually set PYTHONPATH but this seems like a counter-intuitive/hacky way to make python packages available to other software within a given environment.

I'm far from a competent python developer and I don't have a good understanding of what goes on to wrap python for use within Nix so it may be that there is an existing, less manual method for making python packages available to other software.

### Steps to reproduce

Current documentation suggests a number of ways to make python package available for development purposes but given that this application required both R and Python a shell.nix file seemed to be the best option. Using this as a shell.nix file:
```
let pkgs = import <nixpkgs> {}; in
  let
  tarPyPacks = pkgs.python3.withPackages (p: [
    p.Keras p.numpy p.tensorflow
  ]);
  tarRPacks = pkgs.rWrapper.override { 
    packages = with pkgs.rPackages; [ 
      reticulate keras tensorflow 
    ];
  };
  in pkgs.mkShell {
    name = "forwardProgress";
    propagatedBuildInputs = [
      tarPyPacks
      tarRPacks
    ];
   }
```
`echo $PYTHONPATH` does not return a value, nor does `os.environ['PYTHONPATH']` from within the python REPL.

Attempting to use reticulate functions within the generated environment causes a segfault, though I think that has more to do with their error handling.

Changing the shell.nix file as follows remedies the problem:
```
let pkgs = import <nixpkgs> {}; in
  let
  tarPyPacks = pkgs.python3.withPackages (p: [
    p.Keras p.numpy p.tensorflow
  ]);
  tarRPacks = pkgs.rWrapper.override { 
    packages = with pkgs.rPackages; [ 
      reticulate keras tensorflow 
    ];
  };
  in pkgs.mkShell {
    name = "forwardProgress";
    propagatedBuildInputs = [
      tarPyPacks
      tarRPacks
    ];
    shellHook = ''
       export PYTHONPATH="${tarPyPacks}/lib/python3.7:${tarPyPacks}/lib/python3.7/site-packages"
     '';
   }
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172500.aade6ded796 (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172500.aade6ded796"`
 - channels(andrew): `"nixos-18.09beta11.c0bde692f6c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61144
