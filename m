From: "Ji-Haeng Huh" <jhhuh.note@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yasr.meta.mainters is added. yasr's src attribute has changed.
Date: Sat, 25 Feb 2017 21:34:11 +0000
Message-ID: <23188.patch.aeed4fbd9bfa@nixpkgs.nixlore.dev>
In-Reply-To: <23188@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188/commits/aeed4fbd9bfaa05949e37f4aaae53aca7e7749b9
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      | 1 +
 pkgs/applications/audio/yasr/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 07fa9e632eb3..552f273a2cad 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -223,6 +223,7 @@
   jgeerds = "Jascha Geerds <jascha@jgeerds.name>";
   jgertm = "Tim Jaeger <jger.tm@gmail.com>";
   jgillich = "Jakob Gillich <jakob@gillich.me>";
+  jhhuh = "Ji-Haeng Huh <jhhuh.note@gmail.com>";
   jirkamarsik = "Jirka Marsik <jiri.marsik89@gmail.com>";
   joachifm = "Joachim Fasting <joachifm@fastmail.fm>";
   joamaki = "Jussi Maki <joamaki@gmail.com>";
diff --git a/pkgs/applications/audio/yasr/default.nix b/pkgs/applications/audio/yasr/default.nix
index a2ca909c5aa4..b7399ce5d960 100644
--- a/pkgs/applications/audio/yasr/default.nix
+++ b/pkgs/applications/audio/yasr/default.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation rec {
     longDescription = "Yasr is a general-purpose console screen reader for GNU/Linux and other Unix-like operating systems.";
     platforms = stdenv.lib.platforms.unix;
     license = stdenv.lib.licenses.gpl2;
+    maintainers = with stdenv.lib.maintainers; [ jhhuh ];
   };
 }
