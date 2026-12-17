From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pikepdf: fix tests with qpdf 12.4.3
Date: Thu, 17 Dec 2026 23:24:25 +0000
Message-ID: <603992.patch.6b812facf37a@nixpkgs.nixlore.dev>
In-Reply-To: <603992@nixpkgs.nixlore.dev>
References: <603992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603992/commits/6b812facf37aa851962cc572b751fc013c7c761c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11f5abee5ee11211757f12d8b911c2ae8361af12)
---
 pkgs/development/python-modules/pikepdf/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 4fc9ac5dbab9..6b5514cdae6d 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -5,6 +5,7 @@
   clang-tools,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   fonttools,
   hypothesis,
   jbig2dec,
@@ -43,6 +44,13 @@ buildPythonPackage (finalAttrs: {
   };
 
   patches = [
+    # https://github.com/pikepdf/pikepdf/issues/773
+    (fetchpatch {
+      name = "qpdf-12.4.3-compat.patch";
+      url = "https://github.com/pikepdf/pikepdf/commit/e4424cf7975fc407f4c5baaae6e55d62d11cc3d2.patch";
+      excludes = [ "docs/releasenotes/version10.md" ];
+      hash = "sha256-r4v2FF/BDgigpV947hYXky0LIn7HaHKghObux/mdpLA=";
+    })
     (replaceVars ./paths.patch {
       jbig2dec = lib.getExe' jbig2dec "jbig2dec";
       mutool =
