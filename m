From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: how to get a Python packages set that uses an overriden interpreter?
Date: Tue, 21 Mar 2017 08:16:48 +0000
Message-ID: <6756.c288005837@nixpkgs.nixlore.dev>
In-Reply-To: <6756@nixpkgs.nixlore.dev>
References: <6756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6756#issuecomment-288005837
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tkinter` is not build anymore by default. If you need `tkinter` you can use the package `pythonXX.pkgs.tkinter` like any other Python library.
If you want to have a full Python build that includes `tkinter` you can use `pythonXXFull`.

The Python package set is now available as an attribute of the interpreter (`pythonXX.pkgs`). Therefore, if you correctly override the interpreter, the packages will use that version of the interpreter. We should stop using the alias `pythonXXPackages`.

The following `shell.nix` modifies the default Python 2.7 `numpy` used throughout Nixpkgs:
```
let
  pkgs = import <nixpkgs> {
    config = {
      packageOverrides = pkgs: {
        python27 = let
          packageOverrides = self: super: {
            numpy = super.numpy_1_10;
          };
        in pkgs.python27.override {
          inherit packageOverrides;
        };
      };
    };
  };
in pkgs.inkscape
```
I will update the examples in the docs.
