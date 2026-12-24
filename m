From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.pydantic: fix CVE-2026-133421
Date: Thu, 24 Dec 2026 09:41:21 +0000
Message-ID: <606832.patch.1cbeb459b77d@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/1cbeb459b77d674019a8db4b9ee8f1050987f17c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094121.2XkEBzg1YafPea6Vv7zg05pbvST8SlC9nI9PGV8jtFw@z>

---
 pkgs/development/python-modules/pydantic/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index e4b51240b480..b54ff167fb94 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -46,6 +46,14 @@ buildPythonPackage rec {
       excludes = [ "uv.lock" ];
       hash = "sha256-azclSDYY/H8RcerNvI07njwLzr8fyIZ17nM18y/edVo=";
     })
+    (fetchpatch {
+      pname = "CVE-2026-133421";
+      name = "CVE-2026-133421.patch";
+      url = "https://github.com/pydantic/pydantic/commit/b05799a1b13df8132af832f6d69d39ecfa16d7d0.patch";
+      relative = "pydantic";
+      extraPrefix = "pydantic/v1/";
+      hash = "sha256-ZPHOdYe8D0r71P1whUR3rS0gC3FSTk7FjldflnaCl6g=";
+    })
   ]
   # Keep bundled core tests consistent with the patched dependency.
   ++ pydantic-core.patches;
