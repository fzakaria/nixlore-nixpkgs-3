From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libgcrypt: mention PR, upstream issue
Date: Mon, 18 Jun 2018 00:20:57 +0000
Message-ID: <42150.patch.6c16f3d62615@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150/commits/6c16f3d62615050e4f91da31a6122a9fdbce7130
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgcrypt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
index 1a9e19ede23c..473cd2b12b85 100644
--- a/pkgs/development/libraries/libgcrypt/default.nix
+++ b/pkgs/development/libraries/libgcrypt/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
   # The build enables -O2 by default for everything else.
   hardeningDisable = stdenv.lib.optional stdenv.cc.isClang "fortify";
 
+  # Accepted upstream, should be in next update: #42150, https://dev.gnupg.org/T4034
   patches = [ ./fix-jent-locking.patch ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
