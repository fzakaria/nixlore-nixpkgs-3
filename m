From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.tbs: fix build on Linux 6.6
Date: Fri, 11 Dec 2026 17:35:42 +0000
Message-ID: <600927.patch.edcc15d614d2@nixpkgs.nixlore.dev>
In-Reply-To: <600927@nixpkgs.nixlore.dev>
References: <600927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600927/commits/edcc15d614d2666f75c9027510aaa18053231520
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/os-specific/linux/tbs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
index 28e729a6b539..07eea9547064 100644
--- a/pkgs/os-specific/linux/tbs/default.nix
+++ b/pkgs/os-specific/linux/tbs/default.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation {
     sed -i v4l/Makefile \
       -e 's,^OUTDIR ?= /lib/modules,OUTDIR ?= ${kernel.dev}/lib/modules,' \
       -e 's,^SRCDIR ?= /lib/modules,SRCDIR ?= ${kernel.dev}/lib/modules,'
+  ''
+  + lib.optionalString (kernel.kernelAtLeast "6.6" && kernel.kernelOlder "6.7") ''
+    # Linux 6.6 stable backported the single-argument pm_runtime_get_if_active.
+    substituteInPlace backports/backports.txt \
+      --replace-fail "add v6.8-ccs.patch" ""
   '';
 
   buildFlags = [ "VER=${kernel.modDirVersion}" ];
