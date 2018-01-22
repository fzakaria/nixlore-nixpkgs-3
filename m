From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Mon, 22 Jan 2018 01:07:37 +0000
Message-ID: <31492.c359299242@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-359299242
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp thanks. For others (or myself when I forget :-) I got tensorflowWithCuda running using @jpy wheel based build. I am using local nixpkgs github repo under my home directory.. Tracking nixos-unstable. Tested with commit `5402412b97247bcc` plus the following changes.

1. replace `~/nixpkgs/pkgs/development/python-modules/tensorflow/default.nix` with the expression provided above
2. edit `~/nixpkgs/pkgs/top-level/python-packages.nix`. Make the expression for tensorflow look like
```
tensorflow = callPackage ../development/python-modules/tensorflow rec {
   cudaSupport = pkgs.config.cudaSupport or false;
   cudatoolkit = pkgs.cudatoolkit9;
   cudnn = pkgs.cudnn_cudatoolkit9;
  };
```
(Note: This uses a recent version of cudnn that you have to nupload with nix-prefetch-url.)
For completness sake, here's the recent versions I ended up with. Loading cuda after nix packaging can be very flaky.
```
nix-repl> cudnn.version
"7.0.5"
nix-repl> cudatoolkit.version
"9.0.176"
nix-repl> cudnn_cudatoolkit9
«derivation /nix/store/1al281ymrdlhj2z4nhbnycsclwf9yh5n-cudatoolkit-9.0-cudnn-7.0.5.drv»
```
3. Here's a shell.nix that will build an environment good for testing.
```
{ pkgs ? (import <nixpkgs>) {} }: 
with pkgs;

stdenv.mkDerivation {
  name = "MachineLearningEnv";
  buildInputs = [
    pandoc # or other command line tools you may need
    ]
    ++ (with python36Packages; [
    tensorflowWithCuda
    #tensorflow # provides the cpu version
    jupyter
    Keras
    pillow
    widgetsnbextension
    scikitlearn
    seaborn
    matplotlib
    ]);
}

```
