From: "0bobthejanitor" <0bobthejanitor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libqmlbind: init at 0.2.0
Date: Mon, 06 Mar 2017 03:18:00 +0000
Message-ID: <23547.patch.6e1c026b003c@nixpkgs.nixlore.dev>
In-Reply-To: <23547@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547/commits/6e1c026b003cdf9fb1272d2c4c04468865066f86
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libqmlbind/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
index 35f70cdc85fe..aec7c916b721 100644
--- a/pkgs/development/libraries/libqmlbind/default.nix
+++ b/pkgs/development/libraries/libqmlbind/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = "https://github.com/seanchas116/libqmlbind";
     rev = "refs/tags/v${version}";
-    sha256 = "00wm9f6c2pa7587m84831171cwrvxp5y5ndcrr8w668nirnzwvsy";
+    sha256 = "1xz4l8vciqzwlrh9flv8r8gx9cvc9pwjc6md8rsylvf1h58kw98m";
     deepClone = true;
   };
 
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     doxygen Doxyfile
-    popd
   '';
 
   configurePhase = ''
@@ -49,6 +48,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/seanchas116/libqmlbind;
     description = "C bindings for QML, used for binding to other languages";
     license = with licenses; [ mit fdl13 ];
-    maintainers = [ "0BobTheJanitor <Changing Email>" ]
+    maintainers = [ "0BobTheJanitor <Changing Email>" ];
   };
 }
