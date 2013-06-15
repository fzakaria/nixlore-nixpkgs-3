From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openssh simplification
Date: Sat, 15 Jun 2013 07:10:50 +0000
Message-ID: <627.patch.1ac1af84e7f0@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627/commits/1ac1af84e7f0446869b152843d8f5e1aa83a1f3f
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a307df7109a..cfc66cc4417b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1366,19 +1366,13 @@ let
 
   opensc_dnie_wrapper = callPackage ../tools/security/opensc-dnie-wrapper { };
 
-  # an argument is necessary for 
-  # nix-env --arg withKerberos true -iA openssh
-  # to work
-  mkOpenssh = {withKerberos ? false }:
+  openssh =
     callPackage ../tools/networking/openssh {
       hpnSupport = false;
       etcDir = "/etc/ssh";
       pam = if stdenv.isLinux then pam else null;
-      inherit withKerberos;
     };
-
-  openssh = mkOpenssh { };
-  opensshKrb5 = mkOpenssh { withKerberos = true; };
+  opensshKrb5 = openssh.override { withKerberos = true; };
 
   opensp = callPackage ../tools/text/sgml/opensp { };
 
