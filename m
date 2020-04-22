From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add lourkeur
Date: Wed, 22 Apr 2020 11:48:14 +0000
Message-ID: <85765.patch.ffb41f8cf9ca@nixpkgs.nixlore.dev>
In-Reply-To: <85765@nixpkgs.nixlore.dev>
References: <85765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85765/commits/ffb41f8cf9ca4e45714fe84e12799e88c36f2e2f
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 10 ++++++++++
 pkgs/applications/networking/onionshare/default.nix |  1 +
 2 files changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dcf96307c3b7..7284d9665007 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4407,6 +4407,16 @@
       fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";
     }];
   };
+  lourkeur = {
+    name = "Louis Bettens";
+    email = "louis@bettens.info";
+    github = "lourkeur";
+    githubId = 15657735;
+    keys = [{
+      longkeyid = "ed25519/0xDFE1D4A017337E2A";
+      fingerprint = "5B93 9CFA E8FC 4D8F E07A  3AEA DFE1 D4A0 1733 7E2A";
+    }];
+  };
   luis = {
     email = "luis.nixos@gmail.com";
     github = "Luis-Hebendanz";
diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index a151f3fb97dc..77d08692f625 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -48,6 +48,7 @@ let
     homepage = "https://onionshare.org/";
 
     license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ lourkeur ];
   };
 
   common = buildPythonApplication {
