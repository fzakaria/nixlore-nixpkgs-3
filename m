From: "Alexey Levan" <exlevan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pasystray: add meta attributes
Date: Fri, 07 Nov 2014 12:04:00 +0000
Message-ID: <4871.patch.3fb4af7f7557@nixpkgs.nixlore.dev>
In-Reply-To: <4871@nixpkgs.nixlore.dev>
References: <4871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4871/commits/3fb4af7f755741aa29a3b4a97165e67e58e3c9c7
X-GitHub-Login: exlevan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                    |  1 +
 pkgs/tools/audio/pasystray/default.nix | 10 +++++++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 79ed6391d57c..0b255c664ba2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -57,6 +57,7 @@
   ellis = "Ellis Whitehead <nixos@ellisw.net>";
   emery = "Emery Hemingway <emery@vfemail.net>";
   ertes = "Ertugrul Söylemez <ertesx@gmx.de>";
+  exlevan = "Alexey Levan <exlevan@gmail.com>";
   falsifian = "James Cook <james.cook@utoronto.ca>";
   flosse = "Markus Kohlhase <mail@markus-kohlhase.de>";
   fpletz = "Franz Pletz <fpletz@fnordicwalking.de>";
diff --git a/pkgs/tools/audio/pasystray/default.nix b/pkgs/tools/audio/pasystray/default.nix
index 5d072b46aa74..1e1f88705141 100644
--- a/pkgs/tools/audio/pasystray/default.nix
+++ b/pkgs/tools/audio/pasystray/default.nix
@@ -17,7 +17,15 @@ stdenv.mkDerivation rec {
     automake --add-missing
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "PulseAudio system tray";
+
+    home = "https://github.com/christophgysin/pasystray";
+
+    license = licenses.lgpl21Plus;
+
+    maintainers = [ maintainers.exlevan ];
+
+    platfoms = platforms.linux;
   };
 }
