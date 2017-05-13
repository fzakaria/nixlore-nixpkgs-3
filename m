From: =?utf-8?q?Math=C3=A4us_Sander?= <mathaeussander@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecm-tools: init at github master
Date: Sat, 13 May 2017 20:40:24 +0000
Message-ID: <25768.patch.5d706218dbe6@nixpkgs.nixlore.dev>
In-Reply-To: <25768@nixpkgs.nixlore.dev>
References: <25768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25768/commits/5d706218dbe66fcf69a3bb86ad3506218f7fd242
X-GitHub-Login: m3tti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ecm-tools/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/ecm-tools/default.nix

diff --git a/pkgs/applications/misc/ecm-tools/default.nix b/pkgs/applications/misc/ecm-tools/default.nix
new file mode 100644
index 000000000000..fab1f5667587
--- /dev/null
+++ b/pkgs/applications/misc/ecm-tools/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchgit }:
+stdenv.mkDerivation rec {
+  name = "ecm-tools";
+  version = "master";
+
+  src = fetchgit {
+    url = "https://github.com/alucryd/ecm-tools";
+    rev = "55365b02f237f079334f207133dd85b45270ecd9";
+    sha256 = "1arbwnwggkc7ssf0cwwq97k13h7xf2ryjxvf8y028bxaq4xxfchg";
+    fetchSubmodules = true;
+  };
+
+  preInstall = ''
+    mkdir -p "$out/bin"
+    substituteInPlace Makefile --replace "$(DESTDIR)/usr/bin" "$out/bin"
+  '';
+  
+  meta = {
+    description = "Error Code Modeler";
+    longDescription = ''
+      Error Code Modeler
+      Fork of ECM primarily to host the code because upstream seems dead, 
+      with a minor change to how binaries are called to avoid conflicts with 
+      Sage Mathematics' ECM.
+    '';
+  
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.m3tti ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5177932fda6..83197c00e12f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -914,6 +914,8 @@ with pkgs;
 
   ecasound = callPackage ../applications/audio/ecasound { };
 
+  ecm-tools = callPackage ../applications/misc/ecm-tools { };
+
   edac-utils = callPackage ../os-specific/linux/edac-utils { };
 
   eggdrop = callPackage ../tools/networking/eggdrop { };
