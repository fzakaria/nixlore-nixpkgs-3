From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpfm: use placeholder for PREFIX
Date: Thu, 20 Dec 2018 23:22:34 +0000
Message-ID: <52599.patch.8032edf6af80@nixpkgs.nixlore.dev>
In-Reply-To: <52599@nixpkgs.nixlore.dev>
References: <52599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52599/commits/8032edf6af80e6fb435757f81c262127aaf0fa21
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpfm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
index 36e99c8cd911..d64591273bcc 100644
--- a/pkgs/development/libraries/libpfm/default.nix
+++ b/pkgs/development/libraries/libpfm/default.nix
@@ -9,9 +9,9 @@ stdenv.mkDerivation rec {
     sha256 = "0jabhjx77yppr7x38bkfww6n2a480gj62rw0qp7prhdmg19mf766";
   };
 
-  installFlags = "DESTDIR=\${out} PREFIX= LDCONFIG=true";
-
   makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "LDCONFIG=true"
     "ARCH=${stdenv.targetPlatform.uname.processor}"
     "SYS=${stdenv.targetPlatform.uname.system}"
   ];
