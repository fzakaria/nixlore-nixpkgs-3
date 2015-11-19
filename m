From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: apply wrapper to all packages in python.buildEnv extraLibs
Date: Thu, 19 Nov 2015 12:17:18 +0000
Message-ID: <11147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11147
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when constructing a buildEnv and adding packages via
extraLibs, then binaries in extraLibs cannot access the other Python
modules. An example is having ipython/jupyter in extraLibs; in that case
ipython cannot import any other modules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11147
base-commit: 7b7a997a35a4e1672b2ecf6facafe47446a8165b
