From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Name override for openssh_with_kerberos in all-packages.nix and not openssh/default.nix
Date: Sat, 15 Jun 2013 07:10:51 +0000
Message-ID: <627.patch.6432f87a7bb6@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627/commits/6432f87a7bb6d4cb2bef985246da0104316a7c58
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/default.nix | 6 ++----
 pkgs/top-level/all-packages.nix           | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 551b4b90465c..47e9d07c560e 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -17,12 +17,10 @@ let
 in
 
 stdenv.mkDerivation rec {
-  basename = "openssh-6.2p1";
-  # make the option visible
-  name = basename + (if withKerberos then "-krb5" else "");
+  name = "openssh-6.2p1";
 
   src = fetchurl {
-    url = "ftp://ftp.nl.uu.net/pub/OpenBSD/OpenSSH/portable/${basename}.tar.gz";
+    url = "ftp://ftp.nl.uu.net/pub/OpenBSD/OpenSSH/portable/${name}.tar.gz";
     sha1 = "8824708c617cc781b2bb29fa20bd905fd3d2a43d";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfc66cc4417b..dd64928bb4a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1372,7 +1372,7 @@ let
       etcDir = "/etc/ssh";
       pam = if stdenv.isLinux then pam else null;
     };
-  opensshKrb5 = openssh.override { withKerberos = true; };
+  openssh_with_kerberos = pkgs.appendToName "with-kerberos" (openssh.override { withKerberos = true; });
 
   opensp = callPackage ../tools/text/sgml/opensp { };
 
