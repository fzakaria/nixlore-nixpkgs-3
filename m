From: "nagatopain" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4merge init 18.2
Date: Sat, 19 May 2018 20:15:33 +0000
Message-ID: <40789.patch.4b68a298c954@nixpkgs.nixlore.dev>
In-Reply-To: <40789@nixpkgs.nixlore.dev>
References: <40789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40789/commits/4b68a298c954d931b24526027b40fbe8c70691f9
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/p4merge/default.nix            | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/misc/p4merge/default.nix

diff --git a/pkgs/development/tools/misc/p4merge/default.nix b/pkgs/development/tools/misc/p4merge/default.nix
new file mode 100644
index 000000000000..ad8d12c92c46
--- /dev/null
+++ b/pkgs/development/tools/misc/p4merge/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl }:
+
+let 
+  version = "18.2";
+  branch = "1661700";
+in
+
+stdenv.mkDerivation {
+
+  name = "p4merge";
+
+  src = fetchurl {
+    url = "https://cdist2.perforce.com/perforce/r${version}/bin.linux26x86_64/p4v.tgz";
+    sha256 = "18jxk9yf3480c0lgkpm53rkbblmjcv9qd21xilmp0jb9g2plmhfl";
+  };
+
+  installPhase = ''
+    cp -r . $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Helix Visual Merge Tool (P4Merge) is a three-way merging and side-by-side file comparison tool.";
+    homepage = https://www.perforce.com/downloads/visual-merge-tool;
+    license = licenses.openssl;
+    maintainers = [ maintainers.psyanticy ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cd607e0b8ff..48bb5eeb8440 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8149,6 +8149,8 @@ with pkgs;
 
   oprofile = callPackage ../development/tools/profiling/oprofile { };
 
+  p4merge = callPackage ../development/tools/misc/p4merge { };
+
   pahole = callPackage ../development/tools/misc/pahole {};
 
   panopticon = callPackage ../development/tools/analysis/panopticon {};
