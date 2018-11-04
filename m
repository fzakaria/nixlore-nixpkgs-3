From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible_2_4: remove
Date: Sun, 04 Nov 2018 22:05:02 +0000
Message-ID: <49764.patch.905e4c01e332@nixpkgs.nixlore.dev>
In-Reply-To: <49764@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764/commits/905e4c01e3326228e7e8ced9d60ed968d98726ef
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 5 -----
 pkgs/top-level/all-packages.nix      | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index c86a108fc425..d1ae8cb503be 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -47,11 +47,6 @@ let
 in rec {
   # We will carry all the supported versions
 
-  ansible_2_4 = generic {
-    version = "2.4.4.0";
-    sha256  = "0n1k6h0h6av74nw8vq98fmh6q4pq6brpwmx45282vh3bkdmpa0ib";
-  };
-
   ansible_2_5 = generic {
     version = "2.5.11";
     sha256  = "07rhgkl3a2ba59rqh9pyz1p661gc389shlwa2sw1m6wwifg4lm24";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cd0cc4887a8..56c73fa0d05d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8066,7 +8066,6 @@ with pkgs;
   augeas = callPackage ../tools/system/augeas { };
 
   inherit (callPackages ../tools/admin/ansible {})
-    ansible_2_4
     ansible_2_5
     ansible_2_6
     ansible_2_7
