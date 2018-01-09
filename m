From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whois: use libidn2 to support various 'international' domains
Date: Tue, 09 Jan 2018 14:46:06 +0000
Message-ID: <33650.patch.364b21925fe4@nixpkgs.nixlore.dev>
In-Reply-To: <33650@nixpkgs.nixlore.dev>
References: <33650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33650/commits/364b21925fe4aa6b305a5bdd1a709aea2ee89e2d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/whois/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/whois/default.nix b/pkgs/tools/networking/whois/default.nix
index d73c5624aec0..bbee69e0c91b 100644
--- a/pkgs/tools/networking/whois/default.nix
+++ b/pkgs/tools/networking/whois/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, perl, gettext }:
+{ stdenv, fetchFromGitHub, perl, gettext, pkgconfig, libidn2 }:
 
 stdenv.mkDerivation rec {
   version = "5.2.20";
@@ -11,7 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1aamasivfnghr9my1j6c1rf0dfal45axjcjf3mpv0g942bkxqp5b";
   };
 
-  buildInputs = [ perl gettext ];
+  nativeBuildInputs = [ perl gettext pkgconfig ];
+  buildInputs = [ libidn2 ];
 
   preConfigure = ''
     for i in Makefile po/Makefile; do
