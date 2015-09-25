From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] add morphis package
Date: Fri, 25 Sep 2015 09:37:22 +0000
Message-ID: <10052.patch.d6d2ee66b602@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/d6d2ee66b6024353dff4b73c15e5435ca6ca60b0
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0607bc278519..4e91d12c3eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2384,6 +2384,10 @@ let
     pythonPackages = python3Packages;
   };
 
+  morphis = callPackage ../applications/networking/morphis {
+    pythonPackages = python34Packages;
+  };
+
   nsjail = callPackage ../tools/security/nsjail {};
 
   nss_pam_ldapd = callPackage ../tools/networking/nss-pam-ldapd {};
