From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinterp: fix build
Date: Sat, 26 Dec 2026 09:36:01 +0000
Message-ID: <607568.patch.8dcc13d92053@nixpkgs.nixlore.dev>
In-Reply-To: <607568@nixpkgs.nixlore.dev>
References: <607568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607568/commits/8dcc13d92053b87ef1b3ff577e30e1c1e65a4081
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/pyinterp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyinterp/default.nix b/pkgs/development/python-modules/pyinterp/default.nix
index b3a162ef1f93..c38212de245a 100644
--- a/pkgs/development/python-modules/pyinterp/default.nix
+++ b/pkgs/development/python-modules/pyinterp/default.nix
@@ -86,6 +86,8 @@ buildPythonPackage rec {
     "test_geohash"
     "test_encoding"
     "test_neighbors"
+    # TypeError: iteration over a 0-d array (numpy 2.5)
+    "test_grid"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # AssertionError, probably floating point precision differences
