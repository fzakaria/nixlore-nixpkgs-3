From: "Henry Till" <henrytill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: disable on darwin
Date: Tue, 07 Mar 2017 20:06:15 +0000
Message-ID: <23612.patch.f7faf7e97666@nixpkgs.nixlore.dev>
In-Reply-To: <23612@nixpkgs.nixlore.dev>
References: <23612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23612/commits/f7faf7e976669d2dab763aac0e2082087d86bbd7
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 6f3df4e866d6..4fd68470c155 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -28,6 +28,8 @@ let
     sqlite
   ];
 
+  x86_64-noDarwin = builtins.filter (x: x != "x86_64-darwin") stdenv.lib.platforms.x86_64;
+
 in
 
 stdenv.mkDerivation rec {
@@ -80,6 +82,6 @@ stdenv.mkDerivation rec {
     homepage = http://racket-lang.org/;
     license = licenses.lgpl3;
     maintainers = with maintainers; [ kkallio henrytill vrthra ];
-    platforms = platforms.x86_64;
+    platforms = x86_64-noDarwin;
   };
 }
