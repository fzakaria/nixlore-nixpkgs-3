From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/47] Fix dontPatchELF being set after the setup script has been sourced
Date: Thu, 09 Oct 2014 13:57:56 +0000
Message-ID: <4438.patch.d7a4fa26b064@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438/commits/d7a4fa26b064aa294b1f52c61b02770feed6903b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/setup-hook.sh | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
index e27d1ed5b00c..6bc918a4610d 100644
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ b/pkgs/development/tools/misc/patchelf/setup-hook.sh
@@ -2,9 +2,7 @@
 # directories from the RPATH of every library or executable in every
 # output.
 
-if [ -z "$dontPatchELF" ]; then
-    addHook fixupOutput 'patchELF "$prefix"'
-fi
+addHook fixupOutput 'if [ -z "$dontPatchELF" ]; then patchELF "$prefix"; fi'
 
 patchELF() {
     header "patching ELF executables and libraries in $prefix"
