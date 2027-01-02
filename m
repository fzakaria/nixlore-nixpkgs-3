From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smoked-salmon: 0.23.0 -> 0.26.0
Date: Sat, 02 Jan 2027 13:49:16 +0000
Message-ID: <610605.patch.4d2e182eaf1b@nixpkgs.nixlore.dev>
In-Reply-To: <610605@nixpkgs.nixlore.dev>
References: <610605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610605/commits/4d2e182eaf1bd4b555ea082deee0a0af63393ec8
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index f2fff114e03d..ea518321f958 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -18,15 +18,15 @@ let
   ];
 in
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "smoked-salmon";
-  version = "0.23.0";
+  pname = "salmon";
+  version = "0.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smokin-salmon";
     repo = "smoked-salmon";
     tag = finalAttrs.version;
-    hash = "sha256-9kOidZ2Q2ruWlxmzw29FIyo1/cGvUhn+UPvCTVp543Q=";
+    hash = "sha256-gSxPoRHGjqwgJV/LGom4LmnBItla9Jamx5HnYYv5lUE=";
   };
 
   # Upstream tends to use very narrow version constraints
@@ -45,19 +45,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
       aiohttp
       aiohttp-jinja2
       aiohttp-socks
-      aiolimiter
       anyio
       asyncclick
       av
       beautifulsoup4
+      curl-cffi
       deluge-client
       humanfriendly
       jinja2
       msgspec
-      musicbrainzngs
       mutagen
       numpy
       openai
+      packaging
       pillow
       platformdirs
       pycambia
@@ -67,6 +67,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       requests
       send2trash
       tenacity
+      tomlkit
       torf
       tqdm
       transmission-rpc
