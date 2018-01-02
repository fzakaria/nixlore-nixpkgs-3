From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: Fix geoclue2 for macOS
Date: Tue, 02 Jan 2018 00:08:42 +0000
Message-ID: <33304.patch.c3ac19d7f6e6@nixpkgs.nixlore.dev>
In-Reply-To: <33304@nixpkgs.nixlore.dev>
References: <33304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33304/commits/c3ac19d7f6e649447bcfb017c81886c7e12eb1c1
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/geoclue/2.0.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/geoclue/2.0.nix b/pkgs/development/libraries/geoclue/2.0.nix
index 483ee39c2da1..eb8af048a862 100644
--- a/pkgs/development/libraries/geoclue/2.0.nix
+++ b/pkgs/development/libraries/geoclue/2.0.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
      dbus dbus_glib avahi
    ] ++ optionals (!stdenv.isDarwin) [ modemmanager ];
 
-  propagatedBuildInputs = [ dbus dbus_glib glib glib_networking ];
+  propagatedBuildInputs = [ dbus dbus_glib glib ] ++
+    optionals (!stdenv.isDarwin) [ glib_networking ];
 
   preConfigure = ''
      substituteInPlace configure --replace "-Werror" ""
