From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Better documentation for python.buildEnv / virtualenv
Date: Wed, 07 Jan 2015 12:43:08 +0000
Message-ID: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @iElectric we already have some documentation about Python in Nix(OS). However, I find it still confusing when developing Python software with NixOS. There are multiple ways to get things done and it is unclear how they differentiate to each other:

1)
```
with import <nixpkgs> {};

python.buildEnv.override {
  extraLibs = [ pkgs.pythonPackages.pyramid ];
  ignoreCollisions = true;
}
```
What are the use cases? Is it meant for packaging new software for nixpkgs or also for developing environments?

2)
```
      with import <nixpkgs> {};

      buildPythonPackage {
        name = "myproject";

        buildInputs = with pkgs.pythonPackages; [ pyramid ];

        src = ./.;
      }
```
Is this the preferred way to build developing environments? It works very well for me, even IPython is able to import pyramid.

3)
```
$ nix-shell -p pythonPackages.pyramid zlib libjpeg git
```
Is this the same as 2) ? (of course, zlib libjpeg and git are missing in the first example).
If not, what is the correct declarative way for doing this?

Here are some examples from our wiki:
```
$ cat configuration.nix
{
  packageOverrides = pkgs: with pkgs; {
    myPythonEnv = pkgs.myEnvFun {
        name = "mypython";
        buildInputs = [
          python33
          python33Packages.pyramid
          python33Packages.jinja2
        ];
    };
  };
}
```
This one use myEnvFun. Why do I need myEnvFun? Just for installing a "permament" environment whereas nix-shell is "on-the-fly" ? Are there more differences?

Another snippet:
```
 # cat default.nix
 let
   pkgs = import <nixpkgs> {};
 in
 { stdenv ? pkgs.stdenv, python ? pkgs.python, pythonIRClib ? pkgs.pythonIRClib }:

 stdenv.mkDerivation {
   name = "python-nix";
   version = "0.1.0.0";
   src = ./.;
   buildInputs = [ python pythonIRClib ];
 }
```
Is this obsolete? If not, what is the difference between stdenv.mkDerivation and the other examples above?

Another one:
```
   {
     # Define a myEnvFun environment, which makes use of pythonPlone
     packageOverrides = pkgs: rec {

       # Define a version of Python which has access to all the Plone modules
       # For 14.04 don't include "buildEnv".
       pythonPlone = pkgs.pythonFull.buildEnv.override {
         extraLibs = with pkgs.python27Packages; [ Plone ];
       };

       plone = pkgs.myEnvFun {
         name = "plone";
         buildInputs = with pkgs; [
           pythonPlone
           python27Packages.zc_buildout_nix
           stdenv # provides gcc for building python c extensions
        ];
        # Export the path to the custom version of Python with all the goodies
        # Other Python command line utilies could also be used, e.g. IPython
        extraCmds = 
          export PYTHONHOME=${pythonPlone}
          unset http_proxy # otherwise downloads will fail ("nodtd.invalid")
        ;
       };

     };
   }
```
I don't understand why we introduce `pythonPlone`. Is this really needed? What about something like:
```
[...]
       plone = pkgs.myEnvFun {
         name = "plone";
         buildInputs = with pkgs; [
           pythonFull
           python27Packages.Plone
           python27Packages.zc_buildout_nix
           stdenv # provides gcc for building python c extensions
        ];
[...]
```
?

My workflow is usually something like this one:
```
$ cat default.nix 
let
  pkgs = import <nixpkgs> {};
in rec {
  fooEnv = pkgs.myEnvFun {
    name = "foo";
    buildInputs = with pkgs; [
      stdenv
      python34
      python34Packages.virtualenvwrapper
    ];
  };
}
```
I also commit this file to the project repository. This way other developer have the same dev environment. It works for `nix-shell` and `nix-env -f default.nix -iA env-foo`. Sometimes I use it in conjunction with `pip` and `virtualenv`.

Is something wrong with my way?

PS: Is there a way to auto activate a specific virtualenv when using `nix-shell` ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5623
