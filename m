From: "pajowu" <git@ca.pajowu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsmi: init at 0.5.0
Date: Tue, 02 May 2017 11:29:41 +0000
Message-ID: <25433.patch.ab45fcb7a15e@nixpkgs.nixlore.dev>
In-Reply-To: <25433@nixpkgs.nixlore.dev>
References: <25433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25433/commits/ab45fcb7a15e65e281a8ecdf9d786edc06324243
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/libsmi/default.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/tools/misc/libsmi/default.nix

diff --git a/pkgs/tools/misc/libsmi/default.nix b/pkgs/tools/misc/libsmi/default.nix
new file mode 100644
index 000000000000..6616b653f865
--- /dev/null
+++ b/pkgs/tools/misc/libsmi/default.nix
@@ -0,0 +1,16 @@
+{ stdenv , fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "libsmi-${version}";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://www.ibr.cs.tu-bs.de/projects/libsmi/download/${name}.tar.gz";
+    sha256 = "1lslaxr2qcj6hf4naq5n5mparfhmswsgq4wa7zm2icqvvgdcq6pj";
+  };
+
+  meta = with stdenv.lib; {
+    desc = "A Library to Access SMI MIB Information";
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c264059ae082..4fe5a4fad0d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2578,6 +2578,8 @@ with pkgs;
 
   libcpuid = callPackage ../tools/misc/libcpuid { };
 
+  libsmi = callPackage ../tools/misc/libsmi { };
+
   lesspipe = callPackage ../tools/misc/lesspipe { };
 
   liquidsoap = callPackage ../tools/audio/liquidsoap/full.nix {
