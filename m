From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: don't check Python metadata
Date: Mon, 28 Dec 2026 05:21:36 +0000
Message-ID: <608354.patch.4f6ac6dc26aa@nixpkgs.nixlore.dev>
In-Reply-To: <608354@nixpkgs.nixlore.dev>
References: <608354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608354/commits/4f6ac6dc26aa6ee029e01be62acc0a9ae264495a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-docs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 6a8fae5ebd9e..6ed5977f3fd5 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -186,6 +186,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       cp -r impress/configuration $out/${python3.sitePackages}/impress/configuration
     '';
 
+  # project name is impress, not lasuite-docs
+  dontCheckPythonMetadata = true;
+
   passthru.tests = {
     login-and-create-doc = nixosTests.lasuite-docs;
   };
