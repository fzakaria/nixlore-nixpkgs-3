From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: do not map `install_requires` to `propagatedBuildInputs`
Date: Wed, 25 Oct 2017 19:45:14 +0000
Message-ID: <30804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30804
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently we map entries in `install_requires` of `setup()` to `propagatedBuildInputs`. We should not do this because:

- we need to be sure we have Python modules for the correct interpreter version (#30606)
- to circumvent certain circular dependencies (https://github.com/testing-cabal/testtools/issues/236#issuecomment-339437198)

A better solution would be to use e.g. `passthru.install_requires` and letting `buildPythonPackage` recursively add the packages to `buildInputs`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30804
