From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging gpgme python bindings: how to run ./configure while creating the python package
Date: Fri, 13 Oct 2017 16:44:06 +0000
Message-ID: <30392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30392
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to package gpg python bindings that are available here https://dev.gnupg.org/source/gpgme/browse/master/lang/python/ . As you can see there is no setup.py but a setup.py.in  so I need to first run the ./configure before letting the python bindings kick in. I couldn't do it within the buildPythonPackage, also it means that the same ./configure is called twice, one for gpgme, the other for its bindings so I wonder if both shouldn't reside in the same file with sthg like:
```
let 
version= X.X
in
gpgme = mkDerviation {
...
version = version
pythonPkg = buildPythonPackage {
     version = version
    src= "gpgme.src}/lang/python"
}
....
}
```
and then in python-packages.nix
`   gpgme = gpg.pythonPkg;`


My first attempt was using 2 separate files but it's not too successful, here is the new gpg.nix python file:
https://github.com/teto/nixpkgs/blob/50b9f3b5aeb415f6e3cbc6df8731ae9806bd1e21/pkgs/development/python-modules/gpg/default.nix

NB: Notmuch also has bindings as part of its main repository but the setup.py already exists so that's not helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30392
