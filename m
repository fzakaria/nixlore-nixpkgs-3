From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] phpPackages.exts: Add alias so we have the right pcre lib
Date: Wed, 11 Mar 2020 22:12:38 +0000
Message-ID: <82348.patch.387d52106a0f@nixpkgs.nixlore.dev>
In-Reply-To: <82348@nixpkgs.nixlore.dev>
References: <82348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82348/commits/387d52106a0f3835b80a6759c5d0d9400a960916
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index a2b4434aedee..0e044fb04e9d 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -728,7 +728,9 @@ let
     # want to build.
     #
     # These will be passed as arguments to mkExtension above.
-    extensionData = [
+    extensionData = let
+      pcre' = if (lib.versionAtLeast php.version "7.3") then pcre2 else pcre;
+    in [
     ];
 
     # Convert the list of attrs:
