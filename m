From: "gerrydoro" <gerrydoro97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pcp: enable archive compression in pmlogger_daily
Date: Fri, 20 Nov 2026 00:05:41 +0000
Message-ID: <590676.patch.9bdc25ae18ca@nixpkgs.nixlore.dev>
In-Reply-To: <590676@nixpkgs.nixlore.dev>
References: <590676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590676/commits/9bdc25ae18cab2d2f57adc70221476232df42731
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pmlogger_daily only compresses old archives when COMPRESSAFTER is
set, and its default leaves it at "never" unless it finds zstd(1)
(or zx) on PATH.  The service PATH has neither, so the nightly job
silently did nothing: no compression, no merge callbacks, and no
daily reports.

Set PCP_COMPRESSAFTER=0 and put xz(1) on the service PATH.
pmlogcompress then picks xz (first available of zstd:xz:bzip2:gzip)
and compresses with "xz -2 --block-size=10MiB", which libpcp built
with liblzma decompresses transparently.  zstd is deliberately not
added: the package is built without zstd support, so libpcp could
not read .zst volumes back.

Assisted-By: Qwen4 35B-A3B on omlx with OpenCode
---
 nixos/modules/services/monitoring/pcp.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/monitoring/pcp.nix b/nixos/modules/services/monitoring/pcp.nix
index af8a69448fa3..60bbb41a223b 100644
--- a/nixos/modules/services/monitoring/pcp.nix
+++ b/nixos/modules/services/monitoring/pcp.nix
@@ -115,6 +115,12 @@ let
     # set in the environment untouched, so overriding them here works.
     PCP_REMOTE_ARCHIVE_DIR = paths.remoteArchiveDir;
     PCP_SA_DIR = paths.saDir;
+    # Enable archive compression immediately.  pmlogger_daily only
+    # compresses when it finds zstd(1) (or zx) on PATH, but this package
+    # is built without zstd support; with xz(1) available (see
+    # servicePath) pmlogcompress compresses with xz, which libpcp built
+    # with liblzma decompresses transparently again.
+    PCP_COMPRESSAFTER = "0";
     PWDCMND = "pwd";
   };
 
@@ -178,6 +184,10 @@ let
     # The PCP maintenance scripts (pmlogger_daily, ...) probe for helper
     # executables with which(1) when registering callbacks
     pkgs.which
+    # pmlogcompress(1) picks the first of zstd:xz:bzip2:gzip found on
+    # PATH; zstd is deliberately absent because the package has no zstd
+    # support, leaving xz (see PCP_COMPRESSAFTER in pcpEnv)
+    pkgs.xz
     cfg.package
   ];
 in
