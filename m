From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: add missing dependency
Date: Wed, 16 Dec 2026 21:54:36 +0000
Message-ID: <603423.patch.4f13f03fca41@nixpkgs.nixlore.dev>
In-Reply-To: <603423@nixpkgs.nixlore.dev>
References: <603423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603423/commits/4f13f03fca41f659acd1238b89b0a19f746783cf
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29f96edb0572c1f90f7124c11b039282ced09120)
---
 pkgs/by-name/oc/oci-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index e82b08a14dac..e0203d2097f3 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -62,6 +62,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     retrying
     six
     terminaltables
+    urllib3
   ];
 
   pythonRelaxDeps = [
