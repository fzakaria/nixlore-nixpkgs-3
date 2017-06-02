From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: support GitHub in update script
Date: Fri, 02 Jun 2017 07:04:28 +0000
Message-ID: <26320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26320
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The update script uses the PyPI API to determine whether updates are available and uses the hashes it provides. 

Some expressions do not use `fetchPyPi` or `fetchurl` with an url pointing to PyPI`. In those cases, we shouldn't use the PyPI API. 

Therefore, an initial check should be included that checks what kind of repository is used. Then, we can also support GitHub for the few scripts that use it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26320
