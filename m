From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] iucode_tool: init at 2.2
Date: Sun, 07 Jan 2018 11:07:36 +0000
Message-ID: <33563.patch.fcd1220214d1@nixpkgs.nixlore.dev>
In-Reply-To: <33563@nixpkgs.nixlore.dev>
References: <33563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33563/commits/fcd1220214d16c7725636feea107fcefb1230f98
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/iucode_tool/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/iucode_tool/default.nix

diff --git a/pkgs/os-specific/linux/iucode_tool/default.nix b/pkgs/os-specific/linux/iucode_tool/default.nix
new file mode 100644
index 000000000000..e2f6c0540dd9
--- /dev/null
+++ b/pkgs/os-specific/linux/iucode_tool/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitLab, autoreconfHook }:
+let
+  version = "v2.2";
+in
+stdenv.mkDerivation{
+  name = "iucode_tool-${version}";
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  src = fetchFromGitLab {
+    owner = "iucode-tool";
+    repo = "iucode-tool";
+    rev = version;
+    sha256 = "0ndh33rj3l9gp7xkx7m167p2svp4m3fzmzblc6xpz4ldmwsjnrnc";
+  };
+
+  meta = with stdenv.lib; {
+    description = ''
+      iucode_tool is a program to manipulate microcode update
+      collections for Intel:registered: i686 and X86-64 system processors, and
+      prepare them for use by the Linux kernel. Please refer to the project wiki
+      for documentation and more details.
+    '';
+    homepage = https://gitlab.com/iucode-tool/iucode-tool;
+    platforms = platforms.linux;
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2a6958fca47..abd9badb8f95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12611,6 +12611,8 @@ with pkgs;
 
   intel-ocl = callPackage ../os-specific/linux/intel-ocl { };
 
+  iucode_tool = callPackage ../os-specific/linux/iucode_tool { };
+
   iomelt = callPackage ../os-specific/linux/iomelt { };
 
   iotop = callPackage ../os-specific/linux/iotop { };
