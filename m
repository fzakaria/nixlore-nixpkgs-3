From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncssh: backport fix for latest openssl
Date: Mon, 28 Dec 2026 05:54:10 +0000
Message-ID: <608358.patch.18d2c14845cc@nixpkgs.nixlore.dev>
In-Reply-To: <608358@nixpkgs.nixlore.dev>
References: <608358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608358/commits/18d2c14845cc9101037d52377388cc8ad11fdc64
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4df27f130263c6069f5b50d9d1cbcc0863a8187)
---
 pkgs/development/python-modules/asyncssh/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 595ef16723a8..3cf3a46f03e4 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
+  fetchpatch,
   fido2,
   gssapi,
   ifaddr,
@@ -65,6 +66,12 @@ buildPythonPackage (finalAttrs: {
     # However that broke the test on NixOS, failing with
     # "Operation not permitted"
     ./fix-sftp-chmod-test-nixos.patch
+
+    # backport patch to fix tests with latest openssl
+    (fetchpatch {
+      url = "https://github.com/ronf/asyncssh/commit/1951b9117abc138f19ef590bbb2b7b7cc8830b9e.diff";
+      hash = "sha256-JOZ4jZnsp4TZ88QjUvCAdyvbCMNJkUCtYOmswlXwL0M=";
+    })
   ];
 
   disabledTests = [
