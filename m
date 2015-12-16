From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutegram: fix version in name
Date: Wed, 16 Dec 2015 23:06:59 +0000
Message-ID: <11769.patch.5f709b8974cd@nixpkgs.nixlore.dev>
In-Reply-To: <11769@nixpkgs.nixlore.dev>
References: <11769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11769/commits/5f709b8974cdee58232a16697dafdb1082f04ad5
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/telegram/cutegram/default.nix | 2 +-
 .../telegram/libqtelegram-aseman-edition/default.nix            | 2 +-
 .../instant-messengers/telegram/telegram-qml/default.nix        | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/cutegram/default.nix b/pkgs/applications/networking/instant-messengers/telegram/cutegram/default.nix
index 0a1e79365c39..cf559a04fc50 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/cutegram/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/cutegram/default.nix
@@ -3,7 +3,7 @@
 , telegram-qml, libqtelegram-aseman-edition }:
 
 stdenv.mkDerivation rec {
-  name = "cutegram-v${version}";
+  name = "cutegram-${version}";
   version = "2.7.0-stable";
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix b/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix
index 31e0a0dc3996..3149ac3279af 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix
@@ -2,7 +2,7 @@
 , qtbase, qtmultimedia, qtquick1 }:
 
 stdenv.mkDerivation rec {
-  name = "libqtelegram-aseman-edition-v${version}";
+  name = "libqtelegram-aseman-edition-${version}";
   version = "6.0";
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix
index 709dce5e755e..4fc1ee379274 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix
@@ -3,7 +3,7 @@
 , libqtelegram-aseman-edition }:
 
 stdenv.mkDerivation rec {
-  name = "telegram-qml-v${version}";
+  name = "telegram-qml-${version}";
   version = "0.9.1-stable";
 
   src = fetchFromGitHub {
