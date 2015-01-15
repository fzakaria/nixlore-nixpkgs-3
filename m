From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] Revert "glib hooks: move gsettings-schemas if on wrong place"
Date: Thu, 15 Jan 2015 22:48:29 +0000
Message-ID: <5796.patch.92725618b2f8@nixpkgs.nixlore.dev>
In-Reply-To: <5796@nixpkgs.nixlore.dev>
References: <5796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5796/commits/92725618b2f859b27037fd4ef14bf56b4d9fb924
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5df1aadd68a157997c5ff419a8f4e1db23e5a5ae.

It introduced some problems.
---
 pkgs/development/libraries/glib/setup-hook.sh | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
index 8d63af6b9b42..f173744e5ca6 100644
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ b/pkgs/development/libraries/glib/setup-hook.sh
@@ -10,15 +10,8 @@ make_glib_find_gsettings_schemas() {
 
 envHooks+=(make_glib_find_gsettings_schemas)
 
-glibFixupPhase() {
-    # Move gschemas in case the install flag didn't help
-    if [ -d "$prefix/share/glib-2.0/schemas" ]; then
-        mkdir -p "$prefix/share/gsettings-schemas/$name/glib-2.0"
-        mv "$prefix/share/glib-2.0/schemas" "$prefix/share/gsettings-schemas/$name/glib-2.0/"
-    fi
-
-    addToSearchPath GSETTINGS_SCHEMAS_PATH "$prefix/share/gsettings-schemas/$name"
+glibPreFixupPhase() {
+    addToSearchPath GSETTINGS_SCHEMAS_PATH "$out/share/gsettings-schemas/$name"
 }
 
-fixupOutputHooks+=(glibFixupPhase)
-
+preFixupPhases="$preFixupPhases glibPreFixupPhase"
