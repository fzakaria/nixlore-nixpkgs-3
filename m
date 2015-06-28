From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix libcxxStdenv on Linux
Date: Sun, 28 Jun 2015 19:02:55 +0000
Message-ID: <8546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8546
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corrects linkage failures arising from missing -lc++abi and resolves "unused argument" warnings arising due to -stdlib=libc++ serving no purpose when search paths are being supplied explicitly.

Tested libcxxStdenv locally, C++ libraries and programs build and run correctly.

cc @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8546
base-commit: 2c64c34517a4c2b1e30ae12b3f18c6ab59fa9cae
