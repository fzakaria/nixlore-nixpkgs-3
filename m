From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gi: fix buildInputs vs nativeBuildInputs
Date: Tue, 26 May 2020 20:49:09 +0000
Message-ID: <88980.patch.8739893f44f0@nixpkgs.nixlore.dev>
In-Reply-To: <88980@nixpkgs.nixlore.dev>
References: <88980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88980/commits/8739893f44f07691b82f7a6c3537607d48844daa
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation fails at configure stage otherwise
---
 pkgs/development/libraries/gobject-introspection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 0d514c3fd7d8..099345f01081 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
 
   LC_ALL = "en_US.UTF-8"; # for tests
 
-  nativeBuildInputs = [ meson ninja pkgconfig libintl glibcLocales ];
-  buildInputs = [ flex bison python3 setupHook/*move .gir*/ ]
+  nativeBuildInputs = [ flex bison meson ninja python3 pkgconfig libintl glibcLocales ];
+  buildInputs = [ setupHook/*move .gir*/ ]
     ++ stdenv.lib.optional stdenv.isDarwin cctools;
   propagatedBuildInputs = [ libffi glib ];
 
