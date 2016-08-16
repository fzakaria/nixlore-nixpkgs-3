From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python buildEnv does not work for python packages outside of nixpkgs
Date: Tue, 16 Aug 2016 23:22:40 +0000
Message-ID: <17785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17785
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to [the manual](http://nixos.org/nixpkgs/manual/#ssec-python-build-env)

> You can also use env attribute to create local environments with needed packages installed (somewhat comparable to virtualenv).

The example given works (if you change requests to requests2)
```
with import <nixpkgs> {};

(python3.buildEnv.override {
  extraLibs = with python3Packages;
    [ numpy
      requests2
    ];
}).env
```
However using a package that you have built yourself using buildPythonPackage does not work. `nix-shell` finishes successufully but you cannot run python and import the package.
### Steps to reproduce

I have made a very simple python package to test this with. All it does is serve up "hello world" via http on port 8000. I probably could have done something even simpler. So to reproduce:
1. Create a working directory, cd into it.
2. Execute `mkdir sources` -- we want to avoid cloning the source directory into our working directory otherwise we will get a false positive during the python import test (since `import trivial` will work if there is a directory named "trivial" here)
3. Execute `git clone https://code.vitrostudios.com/phil/trivial.git sources/trivial`
4. Create a file `default.nix` here with the contents given below
5. Execute `nix-shell --arg trivial_src ./sources/trivial default.nix`
6. Execute `python3.5 -c "import trivial"` inside the shell environment.
#### `default.nix` contents:
```
{ trivial_src }:

let
  pkgs = import <nixpkgs> {};
  trivial =
    pkgs.python35Packages.buildPythonPackage {
      name = "trivial";
      src = trivial_src;
      meta = {
        homepage = "https://code.vitrostudios.com/phil/trivial";
        description = "Test python package";
      };
    };
in
(pkgs.python35.buildEnv.override {
  extraLibs = 
    [ 
      trivial
    ];
}).env
```
The expected output is the command returns without failure or output.
What actually happens is this:
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named 'trivial'
```
## Technical details
- System: NixOS: 16.03.1199.3234a4a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1199.3234a4a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17785
