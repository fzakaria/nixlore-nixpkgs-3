From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodsecurity: 3.0.17 -> 3.0.19
Date: Mon, 14 Dec 2026 14:14:05 +0000
Message-ID: <602336.patch.d8a77da0ad7c@nixpkgs.nixlore.dev>
In-Reply-To: <602336@nixpkgs.nixlore.dev>
References: <602336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602336/commits/d8a77da0ad7c64c28c3f91ebed99858aebd5f5f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmodsecurity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmodsecurity/package.nix b/pkgs/by-name/li/libmodsecurity/package.nix
index 30453ff1ccd9..9e94eb7667e6 100644
--- a/pkgs/by-name/li/libmodsecurity/package.nix
+++ b/pkgs/by-name/li/libmodsecurity/package.nix
@@ -23,13 +23,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmodsecurity";
-  version = "3.0.17";
+  version = "3.0.19";
 
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "ModSecurity";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OebDDhaOQfOf22MoQ1htHwB25O52OnJBSzZlxhnJ0Zo=";
+    hash = "sha256-XPoMVZRz9OJ0BhBfQMz29h11xCQ+Rx2LLWZykWsC+OY=";
     fetchSubmodules = true;
   };
 
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # https://github.com/owasp-modsecurity/ModSecurity/blob/v3.0.17/build.sh#L6-L25
+    # https://github.com/owasp-modsecurity/ModSecurity/blob/v3.0.19/build.sh#L6-L25
     echo "noinst_HEADERS = \\" > ./src/headers.mk
     ls -1 ./src/ \
         actions/*.h \
