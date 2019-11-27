From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fplll: clean up dependencies
Date: Wed, 27 Nov 2019 21:26:16 +0000
Message-ID: <74372.patch.0fa66219ccfb@nixpkgs.nixlore.dev>
In-Reply-To: <74372@nixpkgs.nixlore.dev>
References: <74372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74372/commits/0fa66219ccfb29c7023aa8af1df7f52fbd8bd5d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoreconfHook implies autotools.
---
 pkgs/development/libraries/fplll/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/fplll/default.nix b/pkgs/development/libraries/fplll/default.nix
index bc337da501a0..d00c9cac93ee 100644
--- a/pkgs/development/libraries/fplll/default.nix
+++ b/pkgs/development/libraries/fplll/default.nix
@@ -1,8 +1,5 @@
 { stdenv
 , fetchFromGitHub
-, autoconf
-, automake
-, libtool
 , gettext
 , autoreconfHook
 , gmp
@@ -21,9 +18,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
     gettext
     autoreconfHook
   ];
