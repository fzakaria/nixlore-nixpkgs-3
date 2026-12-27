From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.alps: update test
Date: Sun, 27 Dec 2026 04:37:11 +0000
Message-ID: <607911.patch.ffc60dcbb37d@nixpkgs.nixlore.dev>
In-Reply-To: <607911@nixpkgs.nixlore.dev>
References: <607911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607911/commits/ffc60dcbb37d7fe8f3be59e3a664742b88772d18
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/alps.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
index b33428378bc2..a1c0a25eaa12 100644
--- a/nixos/tests/alps.nix
+++ b/nixos/tests/alps.nix
@@ -103,7 +103,7 @@ in
             req = Request(
                 urljoin(baseurl, "session"),
                 data=data,
-                headers={"Content-Type": "application/json"},
+                headers={"Content-Type": "application/json", "Origin": baseurl},
                 method="POST",
             )
             with opener.open(req) as ret:
@@ -120,7 +120,11 @@ in
                 print(ret.url)
                 assert ret.url != urljoin(baseurl, "#/login")
 
-            req = Request(urljoin(baseurl, "session"), method="DELETE")
+            req = Request(
+                urljoin(baseurl, "session"),
+                headers={"Origin": baseurl, "X-Requested-With": "XMLHttpRequest"},
+                method="DELETE",
+            )
             with opener.open(req) as ret:
                 # Check that the alps_session cookie is now gone
                 print(cookiejar)
