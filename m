From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Literate: adapt to nixpkgs standards
Date: Sun, 13 Aug 2017 02:25:13 +0000
Message-ID: <28224.patch.916f1a0b8dcf@nixpkgs.nixlore.dev>
In-Reply-To: <28224@nixpkgs.nixlore.dev>
References: <28224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28224/commits/916f1a0b8dcf94e2836c33ddd256532a7248b56e
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../literate-programming/Literate/default.nix | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
index 28ef14a80cc3..4bc3e77dbaa7 100644
--- a/pkgs/development/tools/literate-programming/Literate/default.nix
+++ b/pkgs/development/tools/literate-programming/Literate/default.nix
@@ -1,17 +1,22 @@
 { stdenv, fetchgit, dmd, dub }:
 
 stdenv.mkDerivation {
-  name = "Literate";
+  name = "Literate-2017-05-28";
+
   src = fetchgit {
     url = "https://github.com/zyedidia/Literate.git";
     rev = "23928d64bb19b5101dbcc794da6119beaf59f679";
     sha256 = "094lramvacarzj8443ns18zyv7dxnivwi7kdk5xi5r2z4gx338iq";
   };
-  buildInputs = [dmd dub];
-  preInstall = ''
-  # Gross, but the Makefile doesn't provide an install target
-  mkdir $out
-  cp -R bin $out/bin
-  '';
-  phases = "unpackPhase patchPhase buildPhase checkPhase preInstall fixupPhase";
+
+  buildInputs = [ dmd dub ];
+
+  installPhase = "install -D bin/lit $out/bin/lit";
+
+  meta = with stdenv.lib; {
+    description = "A literate programming tool for any language";
+    homepage    = http://literate.zbyedidia.webfactional.com/;
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
 }
