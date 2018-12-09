From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Credstash not runnable as an application
Date: Sun, 09 Dec 2018 18:13:21 +0000
Message-ID: <47751.c445558948@nixpkgs.nixlore.dev>
In-Reply-To: <47751@nixpkgs.nixlore.dev>
References: <47751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47751#issuecomment-445558948
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sean-bennett112 Thanks for the example, it works!. Looking at the [docs](https://nixos.org/nixpkgs/manual/#python) again I'm starting to understand the situation, and was able to write a shell.nix that references the original credstash derivation rather than re-writing it:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  credstash = python3Packages.toPythonApplication (
    python3Packages.credstash.overridePythonAttrs (old: rec {
      dontWrapPythonPrograms = true;
    })
  );

in mkShell { buildInputs = [ credstash ]; }
```
and it still works:
```sh
$ nix-shell --pure --command 'credstash get my.secret.key'
supersecretvalue
```
> All Python packages reside in pkgs/top-level/python-packages.nix and all applications elsewhere. In case a package is used as both a library and an application, then the package should be in pkgs/top-level/python-packages.nix since only those packages are made available for all interpreter versions.

> A distinction is made between applications and libraries, however, sometimes a package is used as both. In this case the package is added as a library to python-packages.nix and as an application to all-packages.nix. To reduce duplication the toPythonApplication can be used to convert a library to an application.
> The Nix expression shall use buildPythonPackage and be called from python-packages.nix. A reference shall be created from all-packages.nix to the attribute in python-packages.nix, and the toPythonApplication shall be applied to the reference:

We can see this by searching `<nixpkgs>` for assignments to a `youtube-dl` attribute:
```sh
$ cd $(grep -oP 'nixpkgs=\K[^:]+' <<< "$NIX_PATH")

$ grep --include='*.nix' --recursive 'youtube-dl = '
pkgs/top-level/python-packages.nix:  youtube-dl = callPackage ../tools/misc/youtube-dl {};
pkgs/top-level/all-packages.nix:  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
```
And this corresponds to `youtube-dl` being available as both a library and an application:
```sh
$ nix-env -f '<nixpkgs>' --query --available --attr python3.pkgs.youtube-dl
python3.7-youtube-dl-2018.11.18

$ nix-env -f '<nixpkgs>' --query --available --attr youtube-dl
youtube-dl-2018.11.18
```
In contrast, `credstash` has only been provided as a library:
```sh
$ grep --include='*.nix' --recursive 'credstash = '
pkgs/top-level/python-packages.nix:  credstash = callPackage ../development/python-modules/credstash { };

$ nix-env -f '<nixpkgs>' --query --available --attr python3.pkgs.credstash
python3.7-credstash-1.15.0

$ nix-env -f '<nixpkgs>' --query --available --attr credstash
error: attribute 'credstash' in selection path 'credstash' not found
```
So *maybe* the fix is to change [credstash/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/credstash/default.nix) to include:
```nix
  dontWrapPythonPrograms = true;
```
and add a line to all-packages.nix:
```nix
  credstash = with python3Packages; toPythonApplication credstash;
```
I haven't been able to get this working in an overlay, however.
```nix
# credstash-overlay-1.nix
self: super: {
  credstash = super.python3Packages.toPythonApplication (
    super.python3Packages.credstash.overridePythonAttrs (old: rec {
      dontWrapPythonPrograms = true;
    })
  );
}
```
```sh
$ credstash get my.secret.key
Traceback (most recent call last):
  File "/run/current-system/sw/bin/credstash", line 7, in <module>
    from credstash import main
  File "/nix/store/8rmldlvlv1z1xl7w02dy7f5qhkzdrg8z-python3.7-credstash-1.15.0/bin/credstash.py", line 26, in <module>
    import boto3
ModuleNotFoundError: No module named 'boto3'
```
I've tried all combinations of `self` and `super`, as well as the more intricate approach mentioned [here](https://github.com/NixOS/nixpkgs/issues/26487#issuecomment-307363295).
