From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-monado: fix build with lz4 1.11
Date: Wed, 30 Dec 2026 23:35:48 +0000
Message-ID: <609617.patch.51fcaa7f38b1@nixpkgs.nixlore.dev>
In-Reply-To: <609617@nixpkgs.nixlore.dev>
References: <609617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609617/commits/51fcaa7f38b1f29da5f578102e8ab2de1157ab1a
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ba/basalt-monado/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index 5a0059bbbae5..52f3e2382a09 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation {
     fetchSubmodules = true;
   };
 
+  # lz4 1.11 dropped the deprecated LZ4_compress_limitedOutput from its headers
+  postPatch = ''
+    substituteInPlace thirdparty/ros/ros_comm/utilities/roslz4/src/lz4s.c \
+      --replace-fail LZ4_compress_limitedOutput LZ4_compress_default
+  '';
+
   nativeBuildInputs = [
     autoPatchelfHook
     cmake
