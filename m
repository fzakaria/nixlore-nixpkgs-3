From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] Fixing Any::URI::Escape to use URI::Escape::XS
Date: Tue, 02 Jul 2019 12:43:05 +0000
Message-ID: <64137.patch.cf7c280c1311@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/cf7c280c1311b433be72cce70762de799a0a00b7
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 28deb5e06309..05dfed89f39e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -278,10 +278,10 @@ let
       url = "mirror://cpan/authors/id/P/PH/PHRED/${name}.tar.gz";
       sha256 = "e3813cec9f108fa5c0be66e08c1986bfba4d242151b0f9f4ec5e0c5e17108c4c";
     };
-    propagatedBuildInputs = [ URI ];
+    propagatedBuildInputs = [ URI URIEscapeXS];
     meta = {
       description = "Load URI::Escape::XS preferentially over URI::Escape";
-      license = stdenv.lib.licenses.unknown;
+      license = stdenv.lib.licenses.publicDomain;
     };
   };
 
@@ -1706,7 +1706,7 @@ let
       url = "mirror://cpan/authors/id/N/NI/NICS/${name}.tar.gz";
       sha256 = "d845dc3c74862433345989096e23bd37004ed20c160cdab643e596a40b46003f";
     };
-    buildInputs = [ LogAnyAdapterLog4perl LogLog4perl ModuleBuild TestDeep TestException TestLWPUserAgent TestPod ];
+    buildInputs = [ AnyURIEscape LogLog4perl ModuleBuild TestDeep TestException TestLWPUserAgent TestPod ];
     propagatedBuildInputs = [ URIEscapeXS AppCmd CGIExpand Clone ConfigOnion CpanelJSONXS DataCompare DataUUID DataUtil HashMergeSimple IOHandleUtil LWP ListMoreUtils LogAny MIMETypes ModuleInfo Moo MooXAliases ParserMGC PathIteratorRule PathTiny StringCamelCase SubExporter SubQuote TextCSV TextHogan Throwable TryTinyByClass URI URITemplate YAMLLibYAML asa namespaceclean ];
     meta = {
       homepage = https://github.com/LibreCat/Catmandu;
