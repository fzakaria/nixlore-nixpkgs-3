From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-lib: fix build for FreeBSD
Date: Mon, 21 Dec 2026 10:32:06 +0000
Message-ID: <605421.patch.b1fe3d6c8fb3@nixpkgs.nixlore.dev>
In-Reply-To: <605421@nixpkgs.nixlore.dev>
References: <605421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605421/commits/b1fe3d6c8fb3836c20541cf6f597ece41c702632
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src/ucm/main.c uses CLOCK_MONOTONIC_RAW, which FreeBSD lacks, so alsa-lib
failed to build for FreeBSD although its platforms list FreeBSD.  Replace
it with CLOCK_MONOTONIC there, as FreeBSD's own port of alsa-lib does in
audio/alsa-lib/files/patch-src_ucm_main.c.  Only FreeBSD gets the
postPatch, so nothing rebuilds on Linux.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/al/alsa-lib/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index 398edd5f40fe..c6166caec7b8 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./alsa-plugin-conf-multilib.patch
   ];
 
+  # FreeBSD has no CLOCK_MONOTONIC_RAW, which FreeBSD's own port of alsa-lib
+  # replaces with CLOCK_MONOTONIC
+  ${if stdenv.hostPlatform.isFreeBSD then "postPatch" else null} = ''
+    substituteInPlace src/ucm/main.c --replace-fail CLOCK_MONOTONIC_RAW CLOCK_MONOTONIC
+  '';
+
   enableParallelBuilding = true;
 
   postInstall = ''
