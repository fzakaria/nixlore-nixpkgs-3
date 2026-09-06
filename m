From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hardinfo2: give the root helper the tools it needs
Date: Sun, 06 Sep 2026 20:15:34 +0000
Message-ID: <560671.patch.395d12597625@nixpkgs.nixlore.dev>
In-Reply-To: <560671@nixpkgs.nixlore.dev>
References: <560671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560671/commits/395d125976256ceddcbb35ca87d7499b6f847dbf
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906201534.fDFDqcSLf6Fx5VcW-_knQCtrwaIOv2pPSOK6IgVX69c@z>

hwinfo2_fetch_sysdata runs from a systemd unit without the NixOS
PATH, so awk, coreutils, grep, modprobe and dmidecode were missing
and the service failed.

Fixes #541297

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 pkgs/by-name/ha/hardinfo2/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index a91f768a4cfa..65b967c23eb0 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   cmake,
+  coreutils,
   glslang,
   pkg-config,
   libsForQt5,
@@ -36,6 +37,9 @@
   # runtime
   dmidecode,
   gawk,
+  gnugrep,
+  kmod,
+  shadow,
   iperf,
   mesa-demos,
   sysbench,
@@ -141,6 +145,17 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/hardinfo2 \
       --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps} \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.runtimeLibs}
+    wrapProgram $out/bin/hwinfo2_fetch_sysdata \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          dmidecode
+          gawk
+          gnugrep
+          kmod
+          shadow
+        ]
+      }
 
       substituteInPlace $out/lib/systemd/system/hardinfo2.service \
         --replace-fail "ExecStart=/usr/bin/hwinfo2_fetch_sysdata" "ExecStart=$out/bin/hwinfo2_fetch_sysdata"
