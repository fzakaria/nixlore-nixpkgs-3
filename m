From: "Serge Bazanski" <serge@bazanski.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trellis: move boost to buildInputs
Date: Wed, 01 Aug 2018 23:02:04 +0000
Message-ID: <44328.patch.5103988649e1@nixpkgs.nixlore.dev>
In-Reply-To: <44328@nixpkgs.nixlore.dev>
References: <44328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44328/commits/5103988649e19067a064db9ac34bc3b306911916
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/trellis/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/trellis/default.nix b/pkgs/development/tools/trellis/default.nix
index b3b57337db4b..1b0f17b660e6 100644
--- a/pkgs/development/tools/trellis/default.nix
+++ b/pkgs/development/tools/trellis/default.nix
@@ -14,9 +14,12 @@ stdenv.mkDerivation rec {
 
   blah = trellisdb;
 
+  buildInputs = [
+    (boost.override { python = python3; enablePython = true; })
+  ];
+
   nativeBuildInputs = [
     cmake python3
-    (boost.override { python = python3; enablePython = true; })
   ];
 
   src = fetchFromGitHub {
