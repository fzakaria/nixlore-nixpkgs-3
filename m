From: "Roosembert Palacios" <roosembert.palacios@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: move documentation to it's own directory
Date: Mon, 28 Oct 2019 12:06:14 +0000
Message-ID: <72160.patch.1d58de6b01a7@nixpkgs.nixlore.dev>
In-Reply-To: <72160@nixpkgs.nixlore.dev>
References: <72160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72160/commits/1d58de6b01a73c3972546e656d81383564862420
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roosembert Palacios <roosembert.palacios@epfl.ch>
---
 pkgs/applications/graphics/darktable/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 4f4f04af28b1..b89bd59b230e 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -47,6 +47,13 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  # darktable installs for some reason it's documentation on /share/doc/, move it to it's own directory
+  postFixup = ''
+    mv $out/share/doc $out/share/doc_darktable/
+    mkdir $out/share/doc
+    mv $out/share/doc_darktable/ $out/share/doc/darktable
+  '';
+
   meta = with stdenv.lib; {
     description = "Virtual lighttable and darkroom for photographers";
     homepage = https://www.darktable.org;
