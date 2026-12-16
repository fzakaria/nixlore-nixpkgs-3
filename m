From: =?utf-8?q?Stanislav_Ochotnick=C3=BD?= <stanislav@ochotnicky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intune-portal: add libfido2 to runtime library path
Date: Wed, 16 Dec 2026 08:56:46 +0000
Message-ID: <603111.patch.9bb0e77291cc@nixpkgs.nixlore.dev>
In-Reply-To: <603111@nixpkgs.nixlore.dev>
References: <603111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603111/commits/9bb0e77291ccf899b757995fa301c2748baff156
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.2610.8-resolute intune-portal links against libfido2.so.1,
which was missing from the rpath and made it fail to start.

Fixes #602363
---
 pkgs/by-name/in/intune-portal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index 92e9c8f10af0..7e4340d304f0 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -5,6 +5,7 @@
   dpkg,
   libuuid,
   libx11,
+  libfido2,
   curlMinimal,
   openssl_3_5,
   libsecret,
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
           stdenv.cc.cc
           libuuid
           libx11
+          libfido2
           curlMinimal
           openssl_3_5
           libsecret
