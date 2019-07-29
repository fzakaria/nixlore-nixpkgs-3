From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tgt: libxslt and docbook_xsl not needed at runtime
Date: Mon, 29 Jul 2019 18:42:09 +0000
Message-ID: <65565.patch.57437ed653ac@nixpkgs.nixlore.dev>
In-Reply-To: <65565@nixpkgs.nixlore.dev>
References: <65565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65565/commits/57437ed653ac87080b92d3494972c259eb734ce1
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're only there to build the documentation.
---
 pkgs/tools/networking/tgt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/tgt/default.nix b/pkgs/tools/networking/tgt/default.nix
index 6934a5c45a16..8b67cb0e72fb 100644
--- a/pkgs/tools/networking/tgt/default.nix
+++ b/pkgs/tools/networking/tgt/default.nix
@@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
     sha256 = "18bp7fcpv7879q3ppdxlqj7ayqmlh5zwrkz8gch6rq9lkmmrklrf";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ libxslt docbook_xsl makeWrapper ];
 
-  buildInputs = [ libxslt systemd libaio docbook_xsl ];
+  buildInputs = [ systemd libaio ];
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
