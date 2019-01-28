From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] birdfont,xmlbird: add missing meta, oops
Date: Mon, 28 Jan 2019 01:29:43 +0000
Message-ID: <54749.patch.596c7f0cf784@nixpkgs.nixlore.dev>
In-Reply-To: <54749@nixpkgs.nixlore.dev>
References: <54749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54749/commits/596c7f0cf784fc8f906a9be9e3f65ee2df580bb6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/birdfont/default.nix | 7 +++++++
 pkgs/tools/misc/birdfont/xmlbird.nix | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/tools/misc/birdfont/default.nix b/pkgs/tools/misc/birdfont/default.nix
index df65f6f5a637..9dd84471922c 100644
--- a/pkgs/tools/misc/birdfont/default.nix
+++ b/pkgs/tools/misc/birdfont/default.nix
@@ -19,4 +19,11 @@ stdenv.mkDerivation rec {
   buildPhase = "./build.py";
 
   installPhase = "./install.py";
+
+  meta = with stdenv.lib; {
+    description = "Font editor which can generate fonts in TTF, EOT, SVG and BIRDFONT format";
+    homepage = https://birdfont.org;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+  };
 }
diff --git a/pkgs/tools/misc/birdfont/xmlbird.nix b/pkgs/tools/misc/birdfont/xmlbird.nix
index 5acdfea3087a..a5581c84d504 100644
--- a/pkgs/tools/misc/birdfont/xmlbird.nix
+++ b/pkgs/tools/misc/birdfont/xmlbird.nix
@@ -18,4 +18,11 @@ stdenv.mkDerivation rec {
   buildPhase = "./build.py";
 
   installPhase = "./install.py";
+
+  meta = with stdenv.lib; {
+    description = "XML parser for Vala and C programs";
+    homepage = https://birdfont.org/xmlbird.php;
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ dtzWill ];
+  };
 }
