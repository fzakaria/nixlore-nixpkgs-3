From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Changes from code review, + rebase onto nixos-unstable
Date: Wed, 25 Mar 2020 02:07:20 +0000
Message-ID: <83336.patch.172634c16791@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336/commits/172634c167916481d7948ac242d106e2b26ec1ce
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebase was at the suggestion of worldofpeace in IRC. nixos-unstable
may have updates to the Rust build infrastructure that don't exist in
master. Nevertheless, this should still go into master.

Still learning all of the processes. Harder than I expected.
---
 pkgs/applications/misc/fitnesstrax/default.nix | 1 -
 pkgs/top-level/all-packages.nix                | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index b956b6ac8d0c..cc40dfb7696b 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     cairo
     glib
     gdk-pixbuf
-    gtkd
     gtk3
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a97e7ca8756e..e407ab2887dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -947,7 +947,7 @@ in
 
   libfx2 = with python3Packages; toPythonApplication fx2;
 
-  fitnesstrax = callPackage ../applications/misc/fitnesstrax/default.nix { pkgs = pkgs; };
+  fitnesstrax = callPackage ../applications/misc/fitnesstrax/default.nix { };
 
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
