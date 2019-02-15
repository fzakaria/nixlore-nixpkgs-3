From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pamtester: put back in alphabetic order
Date: Fri, 15 Feb 2019 00:37:31 +0000
Message-ID: <55797.patch.2ebe61731d7d@nixpkgs.nixlore.dev>
In-Reply-To: <55797@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797/commits/2ebe61731d7ddad0129da69e802277ffdeba231c
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7888ba6ebdbc..4ddcaa9e8f22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4675,6 +4675,8 @@ in
 
   pal = callPackage ../tools/misc/pal { };
 
+  pamtester = callPackage ../tools/security/pamtester { };
+
   pandoc = haskell.lib.overrideCabal (haskell.lib.justStaticExecutables haskellPackages.pandoc) (drv: {
     configureFlags = drv.configureFlags or [] ++ ["-fembed_data_files"];
     buildDepends = drv.buildDepends or [] ++ [haskellPackages.file-embed];
@@ -4693,8 +4695,6 @@ in
 
   pantable = python3Packages.callPackage ../tools/text/pantable { };
 
-  pamtester = callPackage ../tools/security/pamtester { };
-
   paper-gtk-theme = callPackage ../misc/themes/paper { };
 
   paperwork = callPackage ../applications/office/paperwork { };
