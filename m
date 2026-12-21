From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] das_watchdog: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:24:15 +0000
Message-ID: <605491.patch.15759c6db2d9@nixpkgs.nixlore.dev>
In-Reply-To: <605491@nixpkgs.nixlore.dev>
References: <605491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605491/commits/15759c6db2d907554dead383c66c0038afba0979
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/da/das_watchdog/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/das_watchdog/package.nix b/pkgs/by-name/da/das_watchdog/package.nix
index 14d2545a5adf..95d0ac85a94e 100644
--- a/pkgs/by-name/da/das_watchdog/package.nix
+++ b/pkgs/by-name/da/das_watchdog/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   libgtop,
   xmessage,
-  which,
   pkg-config,
 }:
 
@@ -19,11 +18,18 @@ stdenv.mkDerivation {
     sha256 = "sha256-eacUn/gYCEHtHdQf3lBPYvY3kfN3Bik7AolAPpbbwQs=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'which xmessage' 'echo ${lib.getExe xmessage}'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libgtop
     xmessage
-    which
   ];
 
   installPhase = ''
