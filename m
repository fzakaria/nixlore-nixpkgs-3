From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] busybox: bump copybuf 4kB -> 64kB
Date: Tue, 13 Mar 2018 18:07:14 +0000
Message-ID: <36919.patch.768d258458af@nixpkgs.nixlore.dev>
In-Reply-To: <36919@nixpkgs.nixlore.dev>
References: <36919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36919/commits/768d258458af8f6be4fbe23908442e9d2c7261f9
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 329db7b49053245875e79fbc3dbe26755759dce8)
---
 pkgs/os-specific/linux/busybox/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 878fc5f247c1..9ec84989efb3 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -82,6 +82,9 @@ stdenv.mkDerivation rec {
     # Set paths for console fonts.
     CONFIG_DEFAULT_SETFONT_DIR "/etc/kbd"
 
+    # Bump from 4KB, much faster I/O
+    CONFIG_FEATURE_COPYBUF_KB 64
+
     ${extraConfig}
     CONFIG_CROSS_COMPILER_PREFIX "${stdenv.cc.prefix}"
     EOF
