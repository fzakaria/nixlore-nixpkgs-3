From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] perf-tools: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:54:12 +0000
Message-ID: <605551.patch.6a8d3805a6c4@nixpkgs.nixlore.dev>
In-Reply-To: <605551@nixpkgs.nixlore.dev>
References: <605551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605551/commits/6a8d3805a6c4805973601dc4e5ab2c8131e67c46
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pe/perf-tools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perf-tools/package.nix b/pkgs/by-name/pe/perf-tools/package.nix
index 0730170ac50e..84ff27ce2b97 100644
--- a/pkgs/by-name/pe/perf-tools/package.nix
+++ b/pkgs/by-name/pe/perf-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   perl,
 }:
 
@@ -16,7 +17,13 @@ stdenv.mkDerivation {
     sha256 = "09qnss9pd4kr6qadvp62m2g8sfrj86fksi1rr8m8w4314pzfb93c";
   };
 
-  buildInputs = [ perl ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the tools
+    perl
+  ];
 
   patchPhase = ''
     for i in execsnoop iolatency iosnoop kernel/funcslower killsnoop opensnoop; do
