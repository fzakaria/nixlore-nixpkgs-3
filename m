From: "Eduard Bopp" <eduard.bopp@aepsil0n.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adr-tools: use substituteInPlace instead of patch
Date: Tue, 19 Mar 2019 12:27:25 +0000
Message-ID: <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
In-Reply-To: <57901@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901/commits/a5e87ce91c27dab7b56728462b13e1402ee6b5bd
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/adr-tools/Makefile.patch | 13 -------------
 pkgs/tools/misc/adr-tools/default.nix    |  4 +++-
 2 files changed, 3 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/tools/misc/adr-tools/Makefile.patch

diff --git a/pkgs/tools/misc/adr-tools/Makefile.patch b/pkgs/tools/misc/adr-tools/Makefile.patch
deleted file mode 100644
index 9e85521ee2f5..000000000000
--- a/pkgs/tools/misc/adr-tools/Makefile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 736a0db..68e4685 100644
---- a/Makefile
-+++ b/Makefile
-@@ -17,7 +17,7 @@ $(BUILDDIR)/tests/%.output: tests/%.sh tests/%.expected $(SRC)
- 	@rm -rf $(dir $@)/$*
- 	@mkdir -p $(dir $@)/$*
- 	@(cd $(dir $@)/$* && \
--	  PATH=/bin:/usr/bin:$(abspath src):$(abspath tests) \
-+	  PATH=$(PATH):$(abspath src):$(abspath tests) \
- 	  ADR_DATE=1992-01-12 \
- 	  VISUAL= \
- 	  EDITOR= \
diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
index c1989a8af66a..448adeb9b732 100644
--- a/pkgs/tools/misc/adr-tools/default.nix
+++ b/pkgs/tools/misc/adr-tools/default.nix
@@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "1igssl6853wagi5050157bbmr9j12703fqfm8cd7gscqwjghnk14";
   };
 
-  patches = [ ./Makefile.patch ];
+  postPatch = ''
+    substituteInPlace Makefile --replace '/bin:/usr/bin' '$(PATH)'
+  '';
 
   propagatedBuildInputs = [ getopt bashInteractive ];
 
