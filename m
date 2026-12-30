From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.spnego-http-auth: 1.1.1-unstable-2023-04-14 -> 1.1.4
Date: Wed, 30 Dec 2026 09:41:30 +0000
Message-ID: <609363.patch.f30c37b0bddc@nixpkgs.nixlore.dev>
In-Reply-To: <609363@nixpkgs.nixlore.dev>
References: <609363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609363/commits/f30c37b0bddce72448d72724a88c07142538ee6a
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nginx/modules/spnego-http-auth/package.nix    | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix b/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
index fcc8cfc0556f..aff46c012750 100644
--- a/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
+++ b/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   libkrb5,
   mkNginxPlugin,
@@ -7,15 +8,23 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "spnego-http-auth";
-  version = "1.1.1-unstable-2023-04-14";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "stnoonan";
     repo = "spnego-http-auth-nginx-module";
-    rev = "3575542b3147bd03a6c68a750c3662b0d72ed94e";
-    hash = "sha256-s0m5h7m7dsPD5o2SvBb9L2kB57jwXZK5SkdkGuOmlgs=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-bcLsSLzItq2uwmtcVZ++n0wMgrkaxUDNqpYoJC3u8Ao=";
   };
 
+  patches = [
+    # Backport regressions in v1.1.4
+    (fetchpatch2 {
+      url = "https://github.com/stnoonan/spnego-http-auth-nginx-module/commit/86baff9ad39295d82adf5dfab86605637ed3d39d.patch?full_index=1";
+      hash = "sha256-gtzu6YDMmJXtV8foM+iy/F+1Rm2dUd5OwWSn7JwfiW4=";
+    })
+  ];
+
   buildInputs = [ libkrb5 ];
 
   meta = {
