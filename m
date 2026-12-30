From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.django-rq: fix tests with prometheus-client 0.27.0
Date: Wed, 30 Dec 2026 06:25:38 +0000
Message-ID: <609309.patch.0a51a7dc05b1@nixpkgs.nixlore.dev>
In-Reply-To: <609309@nixpkgs.nixlore.dev>
References: <609309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609309/commits/0a51a7dc05b1dab78c2071a737e5846d6f37039f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-rq/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/django-rq/default.nix b/pkgs/development/python-modules/django-rq/default.nix
index a8a19743c0bc..a2a3e4fc4d43 100644
--- a/pkgs/development/python-modules/django-rq/default.nix
+++ b/pkgs/development/python-modules/django-rq/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hatchling,
   django,
   redis,
@@ -26,6 +27,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-sd1qPPjr4MmS/74OIlmfNCVAJIVXLFC71cwn18n/wNk=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "prometheus-client-0.27.0-compat.patch";
+      url = "https://github.com/rq/django-rq/pull/848.patch";
+      hash = "sha256-ApN6SruTdiH5FjEZ0b6MYk2gFLrxvC/2q7hZtTy/HRw=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [
