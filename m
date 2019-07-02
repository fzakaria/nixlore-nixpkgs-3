From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Catmandu:Init at 1.2002
Date: Tue, 02 Jul 2019 12:42:48 +0000
Message-ID: <64137.patch.dd479a1e8cb2@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/dd479a1e8cb25b2e313934e92e84f7e7b863ee1d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index aedef3cee009..ad4238fb23c0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1687,6 +1687,21 @@ let
     };
   };
 
+  Catmandu = buildPerlModule rec {
+    name = "Catmandu-1.2002";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/N/NI/NICS/${name}.tar.gz";
+      sha256 = "d845dc3c74862433345989096e23bd37004ed20c160cdab643e596a40b46003f";
+    };
+    buildInputs = [ LogAnyAdapterLog4perl LogLog4perl ModuleBuild TestDeep TestException TestLWPUserAgent TestPod ];
+    propagatedBuildInputs = [ AnyURIEscape AppCmd CGIExpand Clone ConfigOnion CpanelJSONXS DataCompare DataUUID DataUtil HashMergeSimple IOHandleUtil LWP ListMoreUtils LogAny MIMETypes ModuleInfo Moo MooXAliases ParserMGC PathIteratorRule PathTiny StringCamelCase SubExporter SubQuote TextCSV TextHogan Throwable TryTinyByClass URI URITemplate YAMLLibYAML asa namespaceclean ];
+    meta = {
+      homepage = https://github.com/LibreCat/Catmandu;
+      description = "A data toolkit";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   CDDB_get = buildPerlPackage rec {
     name = "CDDB_get-2.28";
     src = fetchurl {
