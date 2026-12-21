From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sabnzbd: fix GHSA-m524-v3qr-wf4r
Date: Mon, 21 Dec 2026 21:07:33 +0000
Message-ID: <605713.patch.cc0bbf79a955@nixpkgs.nixlore.dev>
In-Reply-To: <605713@nixpkgs.nixlore.dev>
References: <605713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605713/commits/cc0bbf79a955b0c81b5711eaee05fd64e88e7e02
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to 7zz because it correctly handles -spd used in the fix.

Not-cherry-picked-because: sabnzbd 5.2.0 cannot be backported.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/sa/sabnzbd/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index ee8df1844c55..c0e8c64f5e6c 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -9,7 +9,7 @@
   par2cmdline-turbo,
   unzip,
   unrar,
-  p7zip,
+  _7zz,
   util-linux,
   makeWrapper,
   nixosTests,
@@ -72,7 +72,7 @@ let
     par2cmdline-turbo
     unrar
     unzip
-    p7zip
+    _7zz
     util-linux
   ];
 in
@@ -100,6 +100,12 @@ stdenv.mkDerivation rec {
       excludes = [ "tests/test_nzbobject.py" ];
       hash = "sha256-WJGmviB87tO+z+H8zy1BbncP+/pfJ3POE5UFmIDUet0=";
     })
+    (fetchpatch {
+      name = "GHSA-m524-v3qr-wf4r.patch";
+      url = "https://github.com/sabnzbd/sabnzbd/commit/cf2be460d010c3898e8d51e87a42785326eba2fd.patch";
+      includes = [ "sabnzbd/newsunpack.py" ];
+      hash = "sha256-Sj5ducMhN9rW7U/AUv/U3XOnzqvCuxOeldxz3c+S2po=";
+    })
   ];
 
   nativeBuildInputs = [ makeWrapper ];
