From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] Fix non-deterministic id-generation for the nixos-manual.
Date: Tue, 15 Apr 2014 14:02:30 +0000
Message-ID: <2281.patch.62f00195fce2@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/62f00195fce20b946e0bb40ddb2005d7db006091
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 47e01437ccc4..085299ba9cb5 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -55,7 +55,7 @@ in rec {
 
     inherit sources;
 
-    buildInputs = [ libxml2 libxslt ];
+    buildInputs = [ libxml2 libxslt perl ];
 
     buildCommand = ''
       ${copySources}
@@ -83,6 +83,21 @@ in rec {
         --nonet --xinclude --output $dst/ \
         ${docbook5_xsl}/xml/xsl/docbook/xhtml/chunkfast.xsl ./manual.xml
 
+      # Fix the non-deterministic id-generation used by xsltproc
+      # !!! Move this somewhere else
+      perl -0777 -pi -e '
+          # xsltproc html output id remapping
+          # pretty weird that xsltproc cannot do this
+          # Author: Alexander Kjeldaas <ak@formalprivacy.com>
+          my @parts = split(/(href="#|id="|href="#ftn.|id="ftn.)(id.\d+")/g, $_);
+          my %remap = {};
+          for (my $i = 0; $i < @parts; $i += 3) {
+              my $id = @parts[ $i+2 ];
+              $remap{$id} = $i unless exists $remap{$id};
+              @parts[ $i+2 ] = "idp$remap{$id}\"";
+          }
+          $_ = join "", @parts; ' $dst/manual.html
+
       mkdir -p $dst/images/callouts
       cp ${docbook5_xsl}/xml/xsl/docbook/images/callouts/*.gif $dst/images/callouts/
 
