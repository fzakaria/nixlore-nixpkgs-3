From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add alias for php 5.5 packages.
Date: Thu, 05 Feb 2015 19:37:01 +0000
Message-ID: <6182.patch.4daa4b86e3db@nixpkgs.nixlore.dev>
In-Reply-To: <6182@nixpkgs.nixlore.dev>
References: <6182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6182/commits/4daa4b86e3db2b06145937b066f216adafd7afca
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc169a83c04b..2924e864d416 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4315,6 +4315,11 @@ let
     inherit php pkgs;
   });
 
+  php55Packages = recurseIntoAttrs (import ./php-packages.nix {
+    inherit pkgs;
+    php = php55;
+  });
+
   php54 = callPackage ../development/interpreters/php/5.4.nix { };
 
   php55 = callPackage ../development/interpreters/php/5.5.nix { };
