From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.pydantic: fix CVE-2026-133276
Date: Thu, 24 Dec 2026 09:41:22 +0000
Message-ID: <606832.patch.6e599f5d5fa8@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6e599f5d5fa88d61dc0585e3b250edae0ad13184
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094122.00rAeaLMaT60JWYmZTHebecB-8bGZsQ7K6JuEhczu5w@z>

---
 pkgs/development/python-modules/pydantic/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index b54ff167fb94..bb7671475e54 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -54,6 +54,14 @@ buildPythonPackage rec {
       extraPrefix = "pydantic/v1/";
       hash = "sha256-ZPHOdYe8D0r71P1whUR3rS0gC3FSTk7FjldflnaCl6g=";
     })
+    (fetchpatch {
+      pname = "CVE-2026-133276";
+      name = "CVE-2026-133276.patch";
+      url = "https://github.com/pydantic/pydantic/commit/8724553d50d506b25d17968df0eb384d5dee32cf.patch";
+      relative = "pydantic";
+      extraPrefix = "pydantic/v1/";
+      hash = "sha256-dZyNQwbMZuQeQwVVHkvNQJU9+Jw4TSPtrsTA3ICKyxA=";
+    })
   ]
   # Keep bundled core tests consistent with the patched dependency.
   ++ pydantic-core.patches;
