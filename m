From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simp_le: bump acme dependency to newer version
Date: Mon, 12 Dec 2016 15:30:07 +0000
Message-ID: <21102.patch.c8c6ff4a96f1@nixpkgs.nixlore.dev>
In-Reply-To: <21102@nixpkgs.nixlore.dev>
References: <21102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21102/commits/c8c6ff4a96f1216fdb9c1fae6002b12d1b8deacf
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

acme_0_5_0 is no longer working and removed in another commit
---
 pkgs/tools/admin/simp_le/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index 24bfe043b9d7..b4ed398541f0 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -15,9 +15,13 @@ pythonPackages.buildPythonApplication rec {
       url = "https://github.com/kuba/simp_le/commit/4bc788fdd611c4118c3f86b5f546779723aca5a7.patch";
       sha256 = "0036p11qn3plydv5s5z6i28r6ihy1ipjl0y8la0izpkiq273byfc";
     })
+    (fetchpatch {
+      url = "https://github.com/kuba/simp_le/commit/9ec7efe593cadb46348dc6924c1e6a31f0f9e636.patch";
+      sha256 = "0n3m94n14y9c42185ly47d061g6awc8vb8xs9abffaigxv59k06j";
+    })
   ];
 
-  propagatedBuildInputs = with pythonPackages; [ acme_0_5_0 ];
+  propagatedBuildInputs = with pythonPackages; [ acme ];
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
