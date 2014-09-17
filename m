From: "Russell O'Connor" <roconnor@theorem.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Comment on optional dependencies for Gnupg.
Date: Wed, 17 Sep 2014 00:02:04 +0000
Message-ID: <4120.patch.88b7d32beed5@nixpkgs.nixlore.dev>
In-Reply-To: <4120@nixpkgs.nixlore.dev>
References: <4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4120/commits/88b7d32beed58f4ddb03c5a1d850719651335e74
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/gnupg/default.nix b/pkgs/tools/security/gnupg/default.nix
index d42ae95498a1..45a25d7e2422 100644
--- a/pkgs/tools/security/gnupg/default.nix
+++ b/pkgs/tools/security/gnupg/default.nix
@@ -1,5 +1,7 @@
 { fetchurl, stdenv, readline, zlib, libgpgerror, pth, libgcrypt, libassuan
 , libksba, coreutils, libiconvOrEmpty
+# Each of the dependencies below are optional.
+# Gnupg can be built without them at the cost of reduced functionality.
 , pinentry ? null, openldap ? null, bzip2 ? null, libusb ? null, curl ? null
 }:
 
