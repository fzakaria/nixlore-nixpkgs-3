From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4-qt: skip gui tests on darwin
Date: Fri, 01 Jan 2027 00:37:02 +0000
Message-ID: <609996.patch.d2cfeb7963ac@nixpkgs.nixlore.dev>
In-Reply-To: <609996@nixpkgs.nixlore.dev>
References: <609996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609996/commits/d2cfeb7963ac8c3a38b2a22dca1a220b3e2d8180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f96e243b95bcca9f48e804433e4e0dd0f4ab564)
---
 pkgs/by-name/tr/transmission_4/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index 4c060af6de1b..eab17361093a 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -101,6 +101,11 @@ stdenv.mkDerivation (
     __structuredAttrs = true;
     doCheck = true;
 
+    # These tests fail in darwin sandbox.
+    checkFlags = optionals (stdenv.hostPlatform.isDarwin && enableQt) [
+      "ARGS=-E '^QT[.](add-data|main-window|dbus-interop)$$'"
+    ];
+
     patches = [
       ./0001-Skip-bundle-fixup.patch
     ];
