From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] eclipses.plugins: put standard builders in set
Date: Mon, 27 Jul 2015 21:05:49 +0000
Message-ID: <9020.patch.7fd55cd6d93d@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020/commits/7fd55cd6d93d15a9b31275b6d8152ee4ae0afe58
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes these builder functions available for use outside the file.
That is, plugins can be defined out-of-tree.
---
 pkgs/applications/editors/eclipse/plugins.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 88ebaa4c4a55..1bd8b39ec625 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchzip, unzip }:
 
-let
+rec {
 
   buildEclipsePluginBase =  { name
                             , buildInputs ? []
@@ -62,8 +62,6 @@ let
       '';
     };
 
-in {
-
   anyedittools = buildEclipsePlugin rec {
     name = "anyedit-${version}";
     version = "2.4.15.201504172030";
