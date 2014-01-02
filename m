From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set chunksync package's NIX_LDFLAGS to "-lgcc_s"
Date: Thu, 02 Jan 2014 16:41:43 +0000
Message-ID: <1450.patch.6be05ea80bcf@nixpkgs.nixlore.dev>
In-Reply-To: <1450@nixpkgs.nixlore.dev>
References: <1450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1450/commits/6be05ea80bcf298f77c79c024749282b6de13e85
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works around the pthread_cancel issue
---
 pkgs/tools/backup/chunksync/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/backup/chunksync/default.nix b/pkgs/tools/backup/chunksync/default.nix
index 2ef4aa4ff1ff..e51d6d6acea1 100644
--- a/pkgs/tools/backup/chunksync/default.nix
+++ b/pkgs/tools/backup/chunksync/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [openssl perl];
 
+  NIX_LDFLAGS = "-lgcc_s";
+
   makeFlags = [
     "DESTDIR=$(out)"
     "PREFIX="
