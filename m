From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add python protobuf 3.1
Date: Tue, 21 Feb 2017 19:20:58 +0000
Message-ID: <23054.patch.f01e63453012@nixpkgs.nixlore.dev>
In-Reply-To: <23054@nixpkgs.nixlore.dev>
References: <23054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23054/commits/f01e634530128610338e304862ea9888e5ee0c87
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e429ff4c2aa..b9d1d6dd086e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19301,6 +19301,12 @@ in {
   });
 
   protobuf = self.protobuf2_6;
+  protobuf3_1 = callPackage ../development/python-modules/protobuf.nix {
+    disabled = isPyPy || isPy3k;
+    doCheck = isPy3k;
+    protobuf = pkgs.protobuf3_1;
+  };
+
   # only required by tensorflow
   protobuf3_0_0b2 = callPackage ../development/python-modules/protobuf.nix {
     disabled = isPyPy || isPy3k;
