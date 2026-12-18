From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 91/92] mitmproxy: 12.3.1 -> 12.3.2
Date: Fri, 18 Dec 2026 20:44:11 +0000
Message-ID: <604396.patch.f64a25f649ef@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/f64a25f649ef14bf87ff2e400c47d159f20cd150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218204411.EW_L5LZWBY3N0MxUBWOPUKKyur2nb1el4Zmd_xhlXTA@z>

Diff: https://github.com/mitmproxy/mitmproxy/compare/v12.3.1...v12.3.2

Changelog: https://github.com/mitmproxy/mitmproxy/blob/v12.3.2/CHANGELOG.md
(cherry picked from commit 26e53cac25f0d7b4829ebf248671153c980cf96d)
---
 pkgs/by-name/mi/mitmproxy/package.nix           |  9 +--------
 .../python-modules/mitmproxy/default.nix        | 17 ++---------------
 2 files changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/mi/mitmproxy/package.nix b/pkgs/by-name/mi/mitmproxy/package.nix
index 464d1e6a92e4..468d41a92ce1 100644
--- a/pkgs/by-name/mi/mitmproxy/package.nix
+++ b/pkgs/by-name/mi/mitmproxy/package.nix
@@ -1,11 +1,4 @@
 { python3Packages }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      aioquic = final.aioquic_1_2;
-    }
-  );
-in
-with pythonPackages;
+with python3Packages;
 toPythonApplication mitmproxy
diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 8ac88f3fd2ec..a408cc8b364b 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -10,7 +10,6 @@
   certifi,
   cryptography,
   fetchFromGitHub,
-  fetchpatch,
   flask,
   h11,
   h2,
@@ -41,27 +40,16 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "12.3.1";
+  version = "12.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-Hd8Nk9ycd74aXHodiPKMRGWArpduiAchtxscVZq4W1M=";
+    hash = "sha256-yIWc6kWdWVb5aXQRMUdhj54jHR6TICN9Qj3LD60e3MM=";
   };
 
-  patches = [
-    # Use mitmproxy's own TLS client in test_emudhra, CPython's ssl module rejects
-    # chains with compromised eMudhra intermediate keys since 3.13.18/3.14.10
-    # https://github.com/python/cpython/issues/160040
-    (fetchpatch {
-      name = "fix-test-emudhra.patch";
-      url = "https://github.com/mitmproxy/mitmproxy/commit/992052ee92d7ff4d240eafbe1afdf87c94b3f080.patch";
-      hash = "sha256-kxCt72m8G+yoAWe8xsXjt1U6B2Sh02u8MCFiqi18lng=";
-    })
-  ];
-
   # pins many dependencies way to strict
   pythonRelaxDeps = true;
 
@@ -170,7 +158,6 @@ buildPythonPackage rec {
   };
 
   meta = {
-    broken = lib.versionAtLeast aioquic.version "1.3";
     description = "Man-in-the-middle proxy";
     homepage = "https://mitmproxy.org/";
     changelog = "https://github.com/mitmproxy/mitmproxy/blob/${src.tag}/CHANGELOG.md";
