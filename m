From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellinabox: fix ssl/tls support
Date: Sun, 28 Jun 2015 10:24:47 +0000
Message-ID: <8539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8539
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shellinboxd` was not finding `libssl.so` in it's library path, so it was falling back to ssl disabled mode. Also, the path to `openssl` was hardcoded to `/usr/bin/openssl`, so `shellinaboxd` could not generate SSL certificates once `libssl.so` was added to `LD_LIBRARY_PATH`. 

I also added myself as a maintainer as I'm interested in making a module for this package and want to it's health.

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8539
base-commit: 3ff2dfb7fa9c9ad8c06eac6199aa8443fbd6f003
