From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Python: split buildPythonPackage into two functions
Date: Wed, 31 Aug 2016 08:38:26 +0000
Message-ID: <18143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently we have only `buildPythonPackage` for setuptools and wheels installations. However, we still have quite some packages that do not use setuptools or wheels. This PR provides another function, `mkPythonDerivation`, that 
- sets `pythonPath` so `buildEnv` will function
- adds the `python` interpreter which was typically missing
- wraps the Python programs

thus solving issues like described in https://github.com/NixOS/nixpkgs/issues/17679.

A rebuild is needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18143
base-commit: b17cd148ba7a9eaadd689c49e8b72c80151dcecb
