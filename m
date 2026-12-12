From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] libiscsi: set -Wno-error=unused-but-set-variable
Date: Sat, 12 Dec 2026 15:20:45 +0000
Message-ID: <601400.patch.67d82ab13cce@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/67d82ab13cced5054eee67c6826e603d9aaa088f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152045.KVs6ygq7MvsR_ZB15vx3vMekSgW0tyrb8uvYoKiCBko@z>

this is currently failing on macos, as the code which uses some of these
variables is conditional on the exact platform. "fixing" it with a patch
would just increase code complexity unnecessarily. let's just make this
warning non-fatal.
---
 pkgs/by-name/li/libiscsi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libiscsi/package.nix b/pkgs/by-name/li/libiscsi/package.nix
index 05a41866112d..247f765fbbd7 100644
--- a/pkgs/by-name/li/libiscsi/package.nix
+++ b/pkgs/by-name/li/libiscsi/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-Wno-error=deprecated-declarations"
     # scsi-lowlevel.c:1244:11: error: cast from 'uint8_t *' (aka 'unsigned char *') to 'uint16_t *' (aka 'unsigned short *') increases required alignment from 1 to 2 [-Werror,-Wcast-align]
     "-Wno-error=cast-align"
+    # socket.c:82:17: error: variable 'iface_rr' set but not used [-Werror,-Wunused-but-set-global]
+    # variables are used, but conditional on platform
+    "-Wno-error=unused-but-set-variable"
   ];
 
   meta = {
