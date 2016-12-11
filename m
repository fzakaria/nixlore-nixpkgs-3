From: "Richard Lupton" <richard.lupton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 15:51:24 +0000
Message-ID: <21075.patch.0783a7d262a9@nixpkgs.nixlore.dev>
In-Reply-To: <21075@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075/commits/0783a7d262a929cc1e00ae9049095a17cb1dc662
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added self as package maintainer. Set preferLocalBuild.
---
 lib/maintainers.nix                                   | 1 +
 pkgs/applications/networking/cluster/helm/default.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 8a3584b0b8d0..282588569170 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -384,6 +384,7 @@
   retrry = "Tadas Barzdžius <retrry@gmail.com>";
   rick68 = "Wei-Ming Yang <rick68@gmail.com>";
   rickynils = "Rickard Nilsson <rickynils@gmail.com>";
+  rlupton20 = "Richard Lupton <richard.lupton@gmail.com>";
   rnhmjoj = "Michele Guerini Rocco <micheleguerinirocco@me.com>";
   rob = "Rob Vermaas <rob.vermaas@gmail.com>";
   robberer = "Longrin Wischnewski <robberer@freakmail.de>";
diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 6cd751f970d8..58ac31ce49f5 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "${checksum}";
   };
 
+  preferLocalBuild = true;
+
   buildInputs = [ ];
 
   propagatedBuildInputs = [ kubernetes ];
@@ -37,6 +39,7 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/kubernetes/helm;
     description = "A package manager for kubernetes";
     license = licenses.asl20;
+    maintainers = [ maintainers.rlupton20 ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
