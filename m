From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add myself to maintainers and metadata to wqy-*.
Date: Sat, 08 Feb 2014 22:01:29 +0000
Message-ID: <1711.patch.5181713002e2@nixpkgs.nixlore.dev>
In-Reply-To: <1711@nixpkgs.nixlore.dev>
References: <1711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1711/commits/5181713002e2920684fa46f70020102af8a0aa20
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      | 1 +
 pkgs/data/fonts/wqy-microhei/default.nix | 3 +++
 pkgs/data/fonts/wqy-zenhei/default.nix   | 3 +++
 3 files changed, 7 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fa0d1d81e611..8b53c8ae7387 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -49,6 +49,7 @@
   phreedom = "Evgeny Egorochkin <phreedom@yandex.ru>";
   pierron = "Nicolas B. Pierron <nixos@nbp.name>";
   piotr = "Piotr Pietraszkiewicz <ppietrasa@gmail.com>";
+  pkmx = "Chih-Mao Chen <pkmx.tw@gmail.com>";
   pSub = "Pascal Wittmann <mail@pascal-wittmann.de>";
   qknight = "Joachim Schiele <js@lastlog.de>";
   raskin = "Michael Raskin <7c6f434c@mail.ru>";
diff --git a/pkgs/data/fonts/wqy-microhei/default.nix b/pkgs/data/fonts/wqy-microhei/default.nix
index 97638cb008c0..1d3b3e6d82d4 100644
--- a/pkgs/data/fonts/wqy-microhei/default.nix
+++ b/pkgs/data/fonts/wqy-microhei/default.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A (mainly) Chinese Unicode font";
+    homepage = "http://wenq.org";
+    license = "gplv2"; # with font embedding exceptions
+    maintainers = stdenv.lib.maintainers.pkmx;
   };
 }
 
diff --git a/pkgs/data/fonts/wqy-zenhei/default.nix b/pkgs/data/fonts/wqy-zenhei/default.nix
index 993e584a7d42..e317b863db3a 100644
--- a/pkgs/data/fonts/wqy-zenhei/default.nix
+++ b/pkgs/data/fonts/wqy-zenhei/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A (mainly) Chinese Unicode font";
+    homepage = "http://wenq.org";
+    license = "gplv2"; # with font embedding exceptions
+    maintainers = stdenv.lib.maintainers.pkmx;
   };
 }
 
