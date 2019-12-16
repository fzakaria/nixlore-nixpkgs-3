From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gtest: add pkgsStatic support
Date: Mon, 16 Dec 2019 21:39:15 +0000
Message-ID: <75798.patch.812ccd8e4c2d@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798/commits/812ccd8e4c2d8b9bfe87e20251435140676b6b6b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 16484b47e010..5aa5a103bde2 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -182,6 +182,9 @@ in {
   glog = super.glog.override {
     static = true;
   };
+  gtest = super.gtest.override {
+    static = true;
+  };
   cdo = super.cdo.override {
     enable_all_static = true;
   };
