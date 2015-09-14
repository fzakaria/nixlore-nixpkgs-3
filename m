From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pandas: add libcxx dependency on osx
Date: Mon, 14 Sep 2015 20:08:29 +0000
Message-ID: <9862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9862
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

Pandas was failing to build on darwin, complaining that `complex` could not be found. This file is located in the `libcxx` package, which I added as a dependency and patched the `setup.py` file to include. For whatever reason, this doesn't seem to be a problem on linux.

Tested on OSX 10.10.2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9862
base-commit: 135fc6a76964afbf6f0cb6a52df05303828a9dac
