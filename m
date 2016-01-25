From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add nix-xcode meta
Date: Mon, 25 Jan 2016 05:33:38 +0000
Message-ID: <12604.patch.519c0c521f43@nixpkgs.nixlore.dev>
In-Reply-To: <12604@nixpkgs.nixlore.dev>
References: <12604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12604/commits/519c0c521f435f1a2a3e1c68ca38f5d0f0166ef6
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                          | 2 +-
 pkgs/development/tools/nix-xcode/default.nix | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index def1c4a22d96..a04e6200589d 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -152,7 +152,6 @@
   joachifm = "Joachim Fasting <joachifm@fastmail.fm>";
   joamaki = "Jussi Maki <joamaki@gmail.com>";
   joelmo = "Joel Moberg <joel.moberg@gmail.com>";
-  joelteon = "Joel Taylor <me@joelt.io>";
   jpbernardy = "Jean-Philippe Bernardy <jeanphilippe.bernardy@gmail.com>";
   jwiegley = "John Wiegley <johnw@newartisans.com>";
   jwilberding = "Jordan Wilberding <jwilberding@afiniate.com>";
@@ -239,6 +238,7 @@
   phreedom = "Evgeny Egorochkin <phreedom@yandex.ru>";
   phunehehe = "Hoang Xuan Phu <phunehehe@gmail.com>";
   pierron = "Nicolas B. Pierron <nixos@nbp.name>";
+  pikajude = "Jude Taylor <me@jude.bio>";
   piotr = "Piotr Pietraszkiewicz <ppietrasa@gmail.com>";
   pjbarnoy = "Perry Barnoy <pjbarnoy@gmail.com>";
   pjones = "Peter Jones <pjones@devalot.com>";
diff --git a/pkgs/development/tools/nix-xcode/default.nix b/pkgs/development/tools/nix-xcode/default.nix
index d22ae6cd6dd7..456e21729012 100644
--- a/pkgs/development/tools/nix-xcode/default.nix
+++ b/pkgs/development/tools/nix-xcode/default.nix
@@ -36,4 +36,9 @@ in stdenv.mkDerivation {
     ln -s ${script ./xcrun.sh} $out/bin/xcrun
     ln -s ${script ./xcodebuild.sh} $out/bin/xcodebuild
   '';
+
+  meta = with stdenv.lib; {
+    maintainers = [ maintainers.pikajude ];
+    platforms = platforms.darwin;
+  };
 }
