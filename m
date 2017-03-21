From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: common method for overriding of libraries
Date: Tue, 21 Mar 2017 08:48:27 +0000
Message-ID: <24154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24154
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Most Python library expressions are in `python-packages.nix` and some are called using `callPackage`.
We applied `makeOverridable` to `buildPythonPackage` so we can override the Python packages. However, `callPackage = pkgs.newScope self;` also sets a `override` attribute which is applied later thus taking precedence. We should provide a common method for overriding Python libraries.

Possible methods I can think of:
- Define `callPackage` without providing a `override` attribute. The `override` attribute should now correspond to the one added to `buildPythonPackage` by `makeOverridable`.
- Add a `buildPythonPackage.overridePythonPackage` method.

I suppose the first would be easiest and the second the most robust.

---
It would by the way be nice if `makeOverridable` would allow you to set the attribute used for overriding.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24154
