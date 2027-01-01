From: "rcouto" <605943+rcouto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abcde: add missing runtime dependencies
Date: Fri, 01 Jan 2027 14:10:51 +0000
Message-ID: <610161.patch.d53a9cb3dcc9@nixpkgs.nixlore.dev>
In-Reply-To: <610161@nixpkgs.nixlore.dev>
References: <610161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610161/commits/d53a9cb3dcc94cfcd063bc9fabd3c15725822820
X-GitHub-Login: rcouto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.3-astra)
---
 pkgs/by-name/ab/abcde/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ab/abcde/package.nix b/pkgs/by-name/ab/abcde/package.nix
index 1b64dcbb07e7..5e5adbdc6926 100644
--- a/pkgs/by-name/ab/abcde/package.nix
+++ b/pkgs/by-name/ab/abcde/package.nix
@@ -2,6 +2,13 @@
   lib,
   stdenv,
   fetchurl,
+  coreutils,
+  diffutils,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  inetutils,
   libcdio-paranoia,
   cddiscid,
   wget,
@@ -62,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
           lib.makeBinPath [
             "$out"
             which
+            coreutils
+            diffutils
+            findutils
+            gawk
+            gnugrep
+            gnused
+            inetutils
             libcdio-paranoia
             cddiscid
             wget
