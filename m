From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] extract_url: purify build
Date: Sat, 25 Aug 2018 13:27:51 +0000
Message-ID: <45624.patch.d48ebde8f98a@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624/commits/d48ebde8f98ae912346adb01e55af9c67dd0a06a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/extract_url/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
index e7e963965d54..b079eff111ff 100644
--- a/pkgs/applications/misc/extract_url/default.nix
+++ b/pkgs/applications/misc/extract_url/default.nix
@@ -19,6 +19,10 @@ in stdenv.mkDerivation rec {
 
   makeFlags = "prefix=$(out)";
 
+  postPatch = ''
+    substituteInPlace Makefile --replace /usr/bin/install install
+  '';
+
   postFixup = ''
     wrapProgram "$out/bin/extract_url" \
       --set PERL5LIB "${lib.makeFullPerlPath perlDeps}"
