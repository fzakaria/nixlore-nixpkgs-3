From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Script created by writeScript run at build time
Date: Thu, 11 Apr 2019 07:42:25 +0000
Message-ID: <59299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59299
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a script defined by writeScript and the purpose is to get an executable script to the environment that I launch with nix-shell. However, the script is run at build time when running nix-shell. Is this correct??

### Steps to reproduce

I have the following two files in a directory:

`shell.nix`:
```
let

  pkgs = import <nixpkgs> {};
  testScript = pkgs.writeScript "test-script" ''
    #!/usr/bin/env nix-shell
    #! nix-shell -i sh -p python3Packages.jupyterlab
    set -x
    this_command_does_not_exist
  '';

in pkgs.python3Packages.buildPythonPackage rec {
  name = "foobar";
  src = ./.;
  doCheck = false;
  propagatedBuildInputs = [ testScript ];
}
```
`setup.py`:
```
if __name__ == "__main__":
    from setuptools import setup, find_packages
    setup(
        packages = find_packages(),
        name     = "test",
        version  = "0.0.0",
    )
```
I get the following error:
```
$ nix-shell
+++ this_command_does_not_exist
+++ local p=/nix/store/47kisd1gx1dwd07llx6cm9csra42fsdl-command-not-found/bin/command-not-found
+++ '[' -x /nix/store/47kisd1gx1dwd07llx6cm9csra42fsdl-command-not-found/bin/command-not-found -a -f /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite ']'
+++ /nix/store/47kisd1gx1dwd07llx6cm9csra42fsdl-command-not-found/bin/command-not-found this_command_does_not_exist
this_command_does_not_exist: command not found
+ exitHandler
+ exitCode=127
+ set +e
+ '[' -n '' ']'
+ ((  127 != 0  ))
+ runHook failureHook
++ shopt -po nounset
+ local 'oldOpts=set +o nounset'
+ set -u
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
++ type -t '_callImplicitHook 0 failureHook'
+ '[' '' = function ']'
+ set +u
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ set -u
++ local def=0
++ local hookName=failureHook
++ case "$(type -t "$hookName")" in
+++ type -t failureHook
++ '[' -z '' ']'
++ return 0
+ set -u
+ eval 'set +o nounset'
++ set +o nounset
+ return 0
+ '[' -n '' ']'
+ exit 127
```
Why does the script get run at build time??

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 19.09.git.1c4e204 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59299
