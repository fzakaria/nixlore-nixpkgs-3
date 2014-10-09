From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix: "~/.nixuser/configuration.nix" no longer has to exist.
Date: Thu, 09 Oct 2014 08:43:22 +0000
Message-ID: <4432.patch.669c77143bb6@nixpkgs.nixlore.dev>
In-Reply-To: <4432@nixpkgs.nixlore.dev>
References: <4432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4432/commits/669c77143bb6c4517ca68c32f29769ce1e36b024
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 316ae7afef0d..76960d9c2abc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -98,14 +98,11 @@ let
 
       nixpkgsConfig_ = [{nixpkgs.config = nixpkgsConfig;}];
     in
-      if configuration == []
-      then nixpkgsConfig
-      else
-        (lib.evalModules {
-          modules = configuration ++ nixpkgs_options_base ++ nixuser_modules ++ nixpkgsConfig_;
-          args = {inherit pkgs;};
-          check = true;
-        }).config.nixpkgs.config;
+      (lib.evalModules {
+        modules = configuration ++ nixpkgs_options_base ++ nixuser_modules ++ nixpkgsConfig_;
+        args = {inherit pkgs;};
+        check = true;
+      }).config.nixpkgs.config;
 
 
   # Allow setting the platform in the config file. Otherwise, let's use a reasonable default (pc)
