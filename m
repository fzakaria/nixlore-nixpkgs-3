From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ffado: prevent build tools from leaking into closure
Date: Tue, 18 Jun 2019 00:47:12 +0000
Message-ID: <63393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63393
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FFADO stored paths to various build dependencies and libraries like gcc or pyuic5 (from PyQT) in `$out/lib/libffado/static_info.txt`, thus bringing them into the runtime closure.

With Nix, this information is not really critical, as we can find out the exact dependencies from .drv files in Nix store.

This alone reduced the closure size from 914866184B to 132341176B.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63393
base-commit: 4ef13060f40b3aabc6aa250335fbbfdfc26c5a8b
