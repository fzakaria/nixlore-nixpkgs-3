From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python warrant package doesnt compile with pip 10
Date: Mon, 11 Jun 2018 22:06:41 +0000
Message-ID: <41866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41866
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This issue is related to: https://github.com/capless/warrant/issues/96

The current warrant python package doesn't build and reports:

ModuleNotFoundError: No module named 'pip.req'

This appears to be due to a change in pip 10 which has changed this to pip._internal.

I suspect either pulling the latest version from devel *or* pulling the same version as current but using substituteInPlace to fix this would resolve (workaround) the issue but I can't get this to work. Any tips would be greatly appreciated!

### Steps to reproduce

Attempt to install the warrant python package (or home-assistant since this is a dependency.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41866
