From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] WIP: Fix debian-build
Date: Tue, 02 Apr 2019 11:33:10 +0000
Message-ID: <58777.patch.1ee59aecb460@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/1ee59aecb46092ebac9c11e2acaf6a51f0af7b3b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/release/debian-build.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
index 24cdd5ba811c..50419712bdcd 100644
--- a/pkgs/build-support/release/debian-build.nix
+++ b/pkgs/build-support/release/debian-build.nix
@@ -27,10 +27,9 @@ vmTools.runInLinuxImage (stdenv.mkDerivation (
 
     prePhases = "installExtraDebsPhase sysInfoPhase";
   }
-
-  // removeAttrs args ["vmTools"] //
-
+  //
   {
+    inherit src diskImage stdenv checkinstall fsTranslation debProvides debRequires;
     name = name + "-" + diskImage.name + (if src ? version then "-" + src.version else "");
 
     # !!! cut&paste from rpm-build.nix
