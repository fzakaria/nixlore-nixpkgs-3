From: "Robert Vollmert" <rob@vllmrt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: short TMPDIR for tests on Darwin
Date: Tue, 04 Jul 2017 19:58:33 +0000
Message-ID: <27124.patch.57a0224a426f@nixpkgs.nixlore.dev>
In-Reply-To: <27124@nixpkgs.nixlore.dev>
References: <27124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27124/commits/57a0224a426f1623e4cc2559b1a0f3169f67c561
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes test failures due to overly long nix-daemon socket paths.
---
 pkgs/tools/package-management/nix/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 45dfd52dba19..a90f38ccc095 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -79,6 +79,9 @@ let
 
     doInstallCheck = true;
 
+    # socket path becomes too long otherwise
+    preInstallCheck = lib.optional stdenv.isDarwin "export TMPDIR=/tmp";
+
     separateDebugInfo = stdenv.isLinux;
 
     crossAttrs = {
