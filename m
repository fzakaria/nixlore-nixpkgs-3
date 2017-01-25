From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: setuptools no longer vendors its dependencies
Date: Wed, 25 Jan 2017 17:28:01 +0000
Message-ID: <22139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22139
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From version 34 on setuptools no longer vendors its dependencies.
https://github.com/pypa/setuptools/blob/master/CHANGES.rst#v3400

This affects how we currently bootstrap setuptools. The recommended method is to install the setuptools wheel and the wheels of all its dependencies. Because all these dependencies end up in the 'global scope' during installation, I foresee issues when users would like to install other versions of the dependencies.

The only solution I see is to always build packages that are dependencies of setuptools from wheels, and never from the source archives.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22139
