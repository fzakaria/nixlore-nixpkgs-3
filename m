From: "Elijah Caine" <elijahcainemv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ct: expand name, fixup maintainer.
Date: Wed, 19 Jul 2017 05:10:32 +0000
Message-ID: <27486.patch.1f9ce24b7d8c@nixpkgs.nixlore.dev>
In-Reply-To: <27486@nixpkgs.nixlore.dev>
References: <27486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486/commits/1f9ce24b7d8ca05cc04a52224224a66ac2906fd7
X-GitHub-Login: pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   | 1 +
 pkgs/development/tools/ct/default.nix | 2 +-
 pkgs/top-level/all-packages.nix       | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index dbc598601f7d..e10136bf070e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -172,6 +172,7 @@
   ekleog = "Leo Gaspard <leo@gaspard.io>";
   elasticdog = "Aaron Bull Schaefer <aaron@elasticdog.com>";
   eleanor = "Dejan Lukan <dejan@proteansec.com>";
+  elijahcaine = "Elijah Caine <elijahcainemv@gmail.com>";
   elitak = "Eric Litak <elitak@gmail.com>";
   ellis = "Ellis Whitehead <nixos@ellisw.net>";
   eperuffo = "Emanuele Peruffo <info@emanueleperuffo.com>";
diff --git a/pkgs/development/tools/ct/default.nix b/pkgs/development/tools/ct/default.nix
index ba08179341e7..eaae51f726bb 100644
--- a/pkgs/development/tools/ct/default.nix
+++ b/pkgs/development/tools/ct/default.nix
@@ -28,7 +28,7 @@ buildGoPackage rec {
     description = "Convert a Container Linux Config into Ignition";
     license = licenses.asl20;
     homepage = https://github.com/coreos/container-linux-config-transpiler;
-    maintainers = with maintainers; [ElijahCaine];
+    maintainers = with maintainers; [elijahcaine];
     platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97ee61295962..ef75008398ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -535,7 +535,7 @@ with pkgs;
 
   bonnie = callPackage ../tools/filesystems/bonnie { };
 
-  ct = callPackage ../development/tools/ct { };
+  container-linux-config-transpiler = callPackage ../development/tools/ct { };
 
   djmount = callPackage ../tools/filesystems/djmount { };
 
