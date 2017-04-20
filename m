From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] release-cross: Add more packages to Darwin ARM tests
Date: Thu, 20 Apr 2017 00:51:01 +0000
Message-ID: <25047.patch.e5574dd8ca91@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047/commits/e5574dd8ca9173177fbfea1ef29667a0086d325d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 94c1e6c7ad2e..a2321a954f44 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -45,6 +45,10 @@ let
 
   darwinCommon = {
     buildPackages.binutils = darwin;
+    gmp = darwin;
+    ncurses = darwin;
+    libiconv = darwin;
+    libffi = darwin;
   };
 
 in
